CREATE   PROCEDURE [dbo].[sp_FacturarYVender_PedidoPagado]
    @idPedido              int,
    @idGestion             int,            -- gestión del pedido (si la usás como FK lógica)
    @idEntidadCliente      int,
    @idEntidadSucursal     int,
    @conOOSS               bit,
    @idAfiliado            int      = NULL,
    @codigoAutorizacion    bigint   = NULL,
    @idReceta              int      = NULL,
    @idDivisa              int      = 1,     -- siempre 1, pero parametrizado
    @idMetodoPago          int      = 1,     -- siempre 1 por ahora
    @idEntidadEmpleado     int      = NULL,  -- si no se envía, tomo uno de tipo 3
    @idTipoFactura int,
    @idCondicionIVA int
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        /* -------------------- VALIDACIONES BÁSICAS -------------------- */

        -- 1) El pedido debe estar en estado Pagado (idEstadoPedido = 2) en su historial.
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.HistorialesPedidos hp
            WHERE hp.idPedido = @idPedido
              AND hp.idEstadoPedido = 2
        )
        BEGIN
            THROW 50001, 'El pedido NO está Pagado (idEstadoPedido<>2) en HistorialesPedidos.', 1;
        END

        -- 2) Punto de Venta asociado a la sucursal
        DECLARE @idPtoVenta int;
        SELECT TOP(1) @idPtoVenta = pv.idPuntoVenta
        FROM dbo.PuntosDeVenta pv
        WHERE pv.idEntidadSucursal = @idEntidadSucursal;
        IF @idPtoVenta IS NULL
        BEGIN
            THROW 50002, 'No se encontró un Punto de Venta para la sucursal indicada.', 1;
        END

        -- 3) CUIT/CUIL = nroFiscal del cliente (según tu consigna)
        DECLARE @CUIT_CUIL varchar(20);
        SELECT @CUIT_CUIL = c.nroFiscal
        FROM dbo.Clientes c
        WHERE c.idCliente= @idEntidadCliente;

        IF @CUIT_CUIL IS NULL
        BEGIN
            THROW 50003, 'No se encontró nroFiscal (CUIT/CUIL) para el cliente.', 1;
        END

        -- 4) Si hay OOSS, validar que la receta pertenezca al cliente y que el afiliado sea del cliente
        IF @conOOSS = 1
        BEGIN
            -- Receta con el cliente correcto
            IF NOT EXISTS (
                SELECT 1
                FROM dbo.RecetasMedicas r
                WHERE r.idReceta = @idReceta
                  AND r.idEntidadCliente = @idEntidadCliente
            )
            BEGIN
                THROW 50004, 'La receta no corresponde al cliente indicado.', 1;
            END

            -- Afiliado corresponde a cliente
            IF NOT EXISTS (
                SELECT 1
                FROM dbo.Afiliados a
                WHERE a.idAfiliado = @idAfiliado
                  AND a.idEntidadCliente = @idEntidadCliente
            )
            BEGIN
                THROW 50005, 'El afiliado de OOSS no corresponde al cliente.', 1;
            END
        END

        -- 5) Asegurar empleado si no se pasó (busco un idEntidad con Tipo Empleado = 3)
        IF @idEntidadEmpleado IS NULL
        BEGIN
            SELECT TOP(1) @idEntidadEmpleado = e.idEntidad
            FROM dbo.Entidades e
            WHERE e.idTipoEntidad = 3;  -- empleados
            IF @idEntidadEmpleado IS NULL
                THROW 50006, 'No hay empleados (idTipoEntidad=3) disponibles para registrar la venta.', 1;
        END

        /* -------------------- GENERAR FACTURA -------------------- */
        DECLARE @idFactura int, @nroFactura varchar(10);

        -- Secuencia nroFactura de 10 dígitos, con ceros a la izquierda (simple MAX+1)
        DECLARE @siguiente int =
            ISNULL( (SELECT MAX(TRY_CONVERT(int, nroFactura)) FROM dbo.Facturas), 0 ) + 1;

        SET @nroFactura = RIGHT(REPLICATE('0',10) + CAST(@siguiente AS varchar(10)), 10);

        INSERT INTO dbo.Facturas
        (   
            idTipoFactura,
            nroFactura,          -- 10 dígitos
            fechaFactura,
            idEntidadCliente,
            idEntidadSucursal,
            CUIT_CUIL,
            idPtoVenta,
            conOOSS,-- bit en tu tabla
            idCondicionIVA
        )
        VALUES
        (   @idTipoFactura,
            @nroFactura,
            SYSDATETIME(),
            @idEntidadCliente,
            @idEntidadSucursal,
            @CUIT_CUIL,
            @idPtoVenta,
            @conOOSS,
            @idCondicionIVA
        );

        SET @idFactura = SCOPE_IDENTITY();

        /* -------------------- DETALLES DE LA FACTURA -------------------- 
           Tomo los ítems desde DetallesPedidos del @idPedido.
           NOTA: esta parte asume columnas usuales:
                 idProductoSKU, cantidad, idDetalleListaPublico (precio público), montoPago opcional.
        ------------------------------------------------------------------- */

        -- Precio público por idDetalleListaPublico lo usaremos para base de impuestos y OOSS
        ;WITH DetPedido AS (
            SELECT dp.idProductoSKU, dp.cantidad, dp.idDetalleListaPublico
            FROM dbo.DetallesDePedidos dp
            WHERE dp.idPedido = @idPedido
        )
        INSERT INTO dbo.DetallesFacturas
        (
            idFactura,
            idDetalleListaPrecio,  -- en tu esquema se llama "Precio", corresponde a lista público
            cantidad,
            idMetodoPago,
            montoPago,             -- lo que paga el cliente (después de cobertura OOSS si aplica)
            idDivisa,
            observ
        )
        SELECT
            @idFactura,
            dp.idDetalleListaPublico,
            dp.cantidad,
            @idMetodoPago,
            /* monto del cliente: si hay OOSS, pagoCliente = precioPublico - cobertura; si no, precioPublico */
            CAST(ROUND(
                ISNULL(
                    CASE WHEN @conOOSS = 1
                         THEN (dlp.precioVentaBruto * dp.cantidad) 
                              - ISNULL(oossCob.montoCobertura, 0)
                         ELSE (dlp.precioVentaBruto * dp.cantidad)
                    END, 0.00), 2) AS decimal(18,2)
            ) AS montoPago,
            @idDivisa,
            CONCAT('Pedido #', @idPedido)
        FROM DetPedido dp
        JOIN dbo.detallesListaPublico dlp
              ON dlp.idDetalleListaPublico = dp.idDetalleListaPublico
        OUTER APPLY (
            -- Cobertura estimada OOSS por producto (si aplica)
            SELECT 
                CAST(ROUND( (dlp.precioVentaBruto * dp.cantidad) 
                            * ISNULL(dppo.porcentajeCobertura,0) / 100.0, 2) AS decimal(18,2)) AS montoCobertura
            FROM dbo.DetallesPreciosProdOOSS dppo
            WHERE @conOOSS = 1
              AND dppo.idDetalleListaPublico = dp.idDetalleListaPublico
              -- (si tu tabla tiene plan/obra social, agrega condición por plan/idObraSocial)
        ) oossCob;

        /* -------------------- IMPUESTOS 21% POR DETALLE -------------------- */

        DECLARE @idTipoImpuestoIVA21 int;
        SELECT TOP(1) @idTipoImpuestoIVA21 = ti.idTipoImpuesto
        FROM dbo.TiposDeImpuestos ti
        WHERE ti.tipo LIKE '%IVA%';

        IF @idTipoImpuestoIVA21 IS NULL
        BEGIN
            -- si no hay registro para IVA, creo uno “IVA”
            INSERT INTO dbo.TiposDeImpuestos(tipo) VALUES ('IVA');
            SET @idTipoImpuestoIVA21 = SCOPE_IDENTITY();
        END

        -- Cálculo del 21% sobre precio público * cantidad (según tu consigna, fijo 21%)
        INSERT INTO dbo.DetallesFacturasImpuestos (idDetalleFactura, idTipoImpuesto, alicuota)
        SELECT df.idDetalleFactura, @idTipoImpuestoIVA21, CAST(21.00 AS decimal(5,2))
        FROM dbo.DetallesFacturas df
        WHERE df.idFactura = @idFactura;
        -- (La alícuota se guarda. Si necesitás base/importe, haz otra tabla/columnas. 
        --  Tu esquema guarda solo alícuota y referencia al detalle.) :contentReference[oaicite:7]{index=7}

        /* -------------------- FACTURA OOSS (detalle de cobertura) -------------------- */

        IF @conOOSS = 1
        BEGIN
            DECLARE @idFacturaOOSS int;
            INSERT INTO dbo.FacturasOOSS (idFactura, idAfiliado, codigoAutorizacion, idReceta)
            VALUES (@idFactura, @idAfiliado, @codigoAutorizacion, @idReceta);
            SET @idFacturaOOSS = SCOPE_IDENTITY();

            -- Por cada ítem con cobertura, registro el monto cubierto
            INSERT INTO dbo.DetallesFacturasOOSS (idFacturaOOSS, idProductoObraSocial, monto, idDivisa, observ)
            SELECT
                @idFacturaOOSS,
                dppo.idProductoObraSocial,
                CAST(ROUND( (dlp.precioVentaBruto * dp.cantidad) * dppo.porcentajeCobertura / 100.0, 2) AS decimal(12,2)) AS monto,
                @idDivisa,
                CONCAT('Cobertura ', dppo.porcentajeCobertura, '%')
            FROM dbo.DetallesDePedidos dp
            JOIN dbo.detallesListaPublico dlp
                  ON dlp.idDetalleListaPublico = dp.idDetalleListaPublico

            JOIN dbo.DetallesPreciosProdOOSS dppo
                  ON dppo.idDetalleListaPublico = dp.idDetalleListaPublico;
                  -- (si tu esquema diferencia por obra social/plan, agregar condición)
            -- Estructura de DetallesFacturasOOSS: idFacturaOOSS, idProductoObraSocial, monto, observ, idDivisa :contentReference[oaicite:8]{index=8}
        END

        /* -------------------- GENERAR VENTA RELACIONADA -------------------- */

        DECLARE @idVenta int;
        INSERT INTO dbo.Ventas (idGestion, idFactura, fechaVenta, idEntidadEmpleado)
        VALUES (@idGestion, @idFactura, SYSDATETIME(), @idEntidadEmpleado);
        SET @idVenta = SCOPE_IDENTITY();  -- Ventas: tiene conOOISS, ojo nombre :contentReference[oaicite:9]{index=9}

        -- Si hay OOSS, guardo afiliado/autorización/receta para la venta
        IF @conOOSS = 1
        BEGIN
            INSERT INTO dbo.VentasOOSS (idVenta, idAfiliado, codigoAutorizacion, idReceta)
            VALUES (@idVenta, @idAfiliado, @codigoAutorizacion, @idReceta);  -- :contentReference[oaicite:10]{index=10}
        END

        /* -------------------- HISTORIAL DE VENTA: “Realizada” -------------------- */

        INSERT INTO dbo.HistorialesVentas (idVenta, obeservaciones, fechaActualiz, idEstadoVenta)
        VALUES (@idVenta, 'Venta realizada', SYSDATETIME(), 1); -- estado=1 Realizada, campo “obeservaciones” :contentReference[oaicite:11]{index=11}

        COMMIT TRAN;

        SELECT @idFactura AS idFactura, @nroFactura AS nroFactura, @idVenta AS idVenta;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRAN;
        THROW
        RETURN;
    END CATCH
END

GO

