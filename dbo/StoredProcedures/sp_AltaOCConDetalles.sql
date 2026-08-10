CREATE   PROCEDURE [dbo].[sp_AltaOCConDetalles]
    @idEntidadProveedor   INT,                 -- debe existir en Entidades (FK)
    @idEntidadSucursal    INT,                 -- sucursal/entidad (FK)
    @fechaOC              DATETIME,            -- a futuro
    @idCondicion          INT,                 -- una condición para todas las líneas
    @Detalles             dbo.TVP_DetalleOC READONLY,
    @idOCGenerada         INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRAN;

        /* Validaciones básicas */
        IF NOT EXISTS (SELECT 1 FROM dbo.Entidades WHERE idEntidad = @idEntidadProveedor)
            THROW 60010, 'idEntidadProveedor inexistente en Entidades.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Entidades WHERE idEntidad = @idEntidadSucursal)
            THROW 60011, 'idEntidadSucursal inexistente en Entidades.', 1;

        IF @fechaOC <= GETDATE()
            THROW 60012, 'fechaOC debe ser futura.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.CondicionesComerciales WHERE idCondicion = @idCondicion)
            THROW 60013, 'idCondicion inexistente en CondicionesComerciales.', 1;  -- IDs válidos en tu dump. :contentReference[oaicite:4]{index=4}

        IF NOT EXISTS (SELECT 1 FROM @Detalles) 
            THROW 60014, 'Debe incluir al menos un detalle.', 1;

        IF EXISTS (SELECT 1 FROM @Detalles WHERE cantidad <= 10 OR cantidad >= 300)
            THROW 60015, 'Cada cantidad debe ser > 10 y < 300.', 1;

        /* Validar que los idDetalleListaProveedor existan y mapear SKU */
        IF EXISTS (
            SELECT 1
            FROM @Detalles d
            LEFT JOIN dbo.detallesListaProveedor lp ON lp.idDetalleListaProveedor = d.idDetalleListaProveedor
            WHERE lp.idDetalleListaProveedor IS NULL
        )
            THROW 60016, 'Algún idDetalleListaProveedor no existe.', 1;  -- estructura real. :contentReference[oaicite:5]{index=5}

        /* 1) Insert en OrdenesDeCompra (IDENTITY) */
        INSERT INTO dbo.OrdenesDeCompra (idEntidadProveedor, idEntidadSucursal, fechaOC)
        VALUES (@idEntidadProveedor, @idEntidadSucursal, @fechaOC);  -- idOrdenCompra es IDENTITY. :contentReference[oaicite:6]{index=6}

        SET @idOCGenerada = SCOPE_IDENTITY();

        /* 2) Insert de Detalles (se deriva idProductoSKU desde la lista proveedor) */
        INSERT INTO dbo.DetallesOc
            (idOrdenCompra, idProductoSKU, idDetalleListaProveedor, cantidad, idCondicion, observacion)
        SELECT
            @idOCGenerada,
            lp.idProductoSKU,                  -- tomado de la lista para garantizar coherencia SKU
            d.idDetalleListaProveedor,
            d.cantidad,
            @idCondicion,
            d.observacion
        FROM @Detalles d
        INNER JOIN dbo.detallesListaProveedor lp
            ON lp.idDetalleListaProveedor = d.idDetalleListaProveedor;  -- FK lógica. :contentReference[oaicite:7]{index=7}

        COMMIT;

        SELECT @idOCGenerada AS idOrdenCompra;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK;
        DECLARE @msg NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@msg, 16, 1);
        RETURN;
    END CATCH
END

GO

