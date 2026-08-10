CREATE   PROCEDURE [dbo].[SP_AltaPedidoConDetalles]
    @idEntidadCliente   INT,
    @idEntidadSucursal  INT,
    @requiereEnvio      BIT,
    @idCanalDeIngreso   INT = 3,  -- fijo por ahora
    @Detalle            dbo.TVP_DetallePedido READONLY, -- idProductoSKU, cantidad, idDetalleListaPublico, idMetodoPago, montoPago, observ, idDivisa
    @idPedido           INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        /* ===== Validaciones de cabecera ===== */
        IF NOT EXISTS (
            SELECT 1 FROM dbo.Entidades
            WHERE idEntidad = @idEntidadCliente AND idTipoEntidad = 1
        )
            THROW 50010, 'idEntidadCliente inválido o no es de tipo 1 (Cliente).', 1;

        IF NOT EXISTS (
            SELECT 1 FROM dbo.Entidades
            WHERE idEntidad = @idEntidadSucursal AND idTipoEntidad = 4
        )
            THROW 50011, 'idEntidadSucursal inválido o no es de tipo 4 (Sucursal).', 1;

        IF (SELECT COUNT(*) FROM @Detalle) NOT BETWEEN 2 AND 6
            THROW 50012, 'El pedido debe tener entre 2 y 6 renglones de detalle.', 1;

        /* ===== Normalizo datos del TVP a tablas variables (evita CTE + IF) ===== */
        DECLARE @D TABLE(
            idProductoSKU INT NOT NULL,
            cantidad INT NOT NULL,
            idDetalleListaPublico INT NOT NULL,
            idMetodoPago INT NOT NULL,
            montoPago DECIMAL(18,2) NOT NULL,
            observ VARCHAR(400) NOT NULL,
            idDivisa INT NOT NULL
        );

        INSERT INTO @D
        SELECT idProductoSKU, cantidad, idDetalleListaPublico, idMetodoPago, montoPago, observ, idDivisa
        FROM @Detalle;

        DECLARE @L TABLE(
            idDetalleListaPublico INT NOT NULL,
            idProductoSKU INT NOT NULL,
            precioVentaBruto DECIMAL(18,2) NOT NULL,
            idDivisa INT NOT NULL
        );

        INSERT INTO @L (idDetalleListaPublico, idProductoSKU, precioVentaBruto, idDivisa)
        SELECT idDetalleListaPublico, idProductoSKU, precioVentaBruto, idDivisa
        FROM dbo.detallesListaPublico;

        /* ===== Validaciones de detalle ===== */

        -- idDetalleListaPublico debe corresponder al mismo SKU
        IF EXISTS (
            SELECT 1
            FROM @D d
            LEFT JOIN @L l
              ON d.idDetalleListaPublico = l.idDetalleListaPublico
             AND d.idProductoSKU = l.idProductoSKU
            WHERE l.idDetalleListaPublico IS NULL
        )
            THROW 50013, 'Hay renglones donde idDetalleListaPublico no corresponde al idProductoSKU.', 1;

        -- Divisa del detalle debe coincidir con la de la lista
        IF EXISTS (
            SELECT 1
            FROM @D d
            JOIN @L l
              ON d.idDetalleListaPublico = l.idDetalleListaPublico
             AND d.idProductoSKU = l.idProductoSKU
            WHERE d.idDivisa <> l.idDivisa
        )
            THROW 50014, 'Hay renglones con idDivisa distinto al de la lista pública.', 1;

        -- montoPago debe cubrir exactamente cantidad * precioVentaBruto por renglón
        IF EXISTS (
            SELECT 1
            FROM @D d
            JOIN @L l
              ON d.idDetalleListaPublico = l.idDetalleListaPublico
             AND d.idProductoSKU = l.idProductoSKU
            WHERE d.montoPago <> d.cantidad * l.precioVentaBruto
        )
            THROW 50015, 'montoPago debe ser igual a (cantidad * precioVentaBruto) por renglón.', 1;

        /* ===== Alta del pedido ===== */
        BEGIN TRAN;

        -- 1) Gestiones (tipo = 3) -> capturo id
        INSERT INTO dbo.Gestiones (idGestionTipo) VALUES (3);
        SET @idPedido = SCOPE_IDENTITY();

        -- 2) Pedidos (usa idGestion como idPedido) con fecha actual
        INSERT INTO dbo.Pedidos
            (idPedido, idEntidadCliente, fechaPedido, idEntidadSucursal, requiereEnvio, idCanalDeIngreso)
        VALUES
            (@idPedido, @idEntidadCliente, GETDATE(), @idEntidadSucursal, @requiereEnvio, @idCanalDeIngreso);

        -- 3) Detalles
        INSERT INTO dbo.DetallesDePedidos
            (idPedido, idProductoSKU, cantidad, idDetalleListaPublico, idMetodoPago, montoPago, observ, idDivisa)
        SELECT
            @idPedido, d.idProductoSKU, d.cantidad, d.idDetalleListaPublico, d.idMetodoPago, d.montoPago, d.observ, d.idDivisa
        FROM @D d;

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END

GO

