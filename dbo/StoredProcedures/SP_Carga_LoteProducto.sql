CREATE   PROCEDURE [dbo].[SP_Carga_LoteProducto]
    @idProductoSKU        int,
    @idAlmacen            int,
    @nroLote              varchar(50),
    @fechaFabricacion     datetime = NULL,
    @fechaVencimiento     datetime = NULL,
    @fechaIngreso         datetime = NULL,
    @cantidadInicial      int,
    @idUnidadDeMedida     int,
    @idRemito             int = NULL,         -- NULL = ingreso sin remito (carga inicial, ajuste, donacion)
    @idEstadoLote         int = 1,            -- p.ej. 1 = Disponible
    @idTipoOperacion      int = NULL,         -- si NULL, busca 'Ingreso'
    @idLote               int  OUTPUT,
    @SuperaMax            bit  OUTPUT,
    @QuedaBajoMin         bit  OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRAN;

        -- 1) Validaciones básicas
        IF @cantidadInicial <= 0
            THROW 51000, 'La cantidad inicial debe ser > 0.', 1;

        -- SKU y requisitos
        DECLARE @requiereLote bit, @requiereVenc bit;
        SELECT @requiereLote = requiereLote,
               @requiereVenc = requiereVencimiento
        FROM dbo.ProductosSKU
        WHERE idProductoSKU = @idProductoSKU;

        IF @requiereLote IS NULL
            THROW 51000, 'SKU no existe.', 1;

        IF @requiereLote = 1 AND (@nroLote IS NULL OR LTRIM(RTRIM(@nroLote)) = '')
            THROW 51000, 'El SKU requiere número de lote.', 1;

        IF @requiereVenc = 1 AND (@fechaFabricacion IS NULL OR @fechaVencimiento IS NULL)
            THROW 51000, 'El SKU requiere fechas de fabricación y vencimiento.', 1;

        IF @fechaFabricacion IS NOT NULL AND @fechaVencimiento IS NOT NULL AND @fechaVencimiento <= @fechaFabricacion
            THROW 51000, 'Fecha de vencimiento debe ser > fecha de fabricación.', 1;

        -- 2) Resolver sucursal a partir del almacén (para Historial)
        DECLARE @idEntidadSucursal int;
        SELECT @idEntidadSucursal = a.idEntidadSucursal
        FROM dbo.Almacenes a
        WHERE a.idAlmacen = @idAlmacen;

        IF @idEntidadSucursal IS NULL
            THROW 51000, 'Almacén no válido.', 1;

        -- 3) Resolver idTipoOperacion si no viene (busca "Ingreso")
        IF @idTipoOperacion IS NULL
        BEGIN
            SELECT TOP (1) @idTipoOperacion = t.idTipoOperacion
            FROM dbo.TiposOperaciones t
            WHERE t.tipo = 'Ingreso';
            IF @idTipoOperacion IS NULL
                THROW 51000, 'No se encontró el tipo de operación "Ingreso".', 1;
        END

        -- 4) Insertar en Lotes (idLote es IDENTITY)
        INSERT INTO dbo.Lotes
        (
            idProductoSKU, nroLote, fechaFabricacion, fechaVencimiento,
            fechaIngreso, cantidadInicialProdSKU, idUnidadDeMedida, idRemito
        )
        VALUES
        (
            @idProductoSKU, @nroLote, @fechaFabricacion, @fechaVencimiento,
            ISNULL(@fechaIngreso, SYSUTCDATETIME()), @cantidadInicial, @idUnidadDeMedida, @idRemito
        );

        SET @idLote = SCOPE_IDENTITY();

        -- 5) Insertar en StocksLote (todo disponible al ingresar)
        INSERT INTO dbo.StocksLote
        (
            idLote, idAlmacen, cantidadDisponible, cantidadEnEspera, idEstado
        )
        VALUES
        (
            @idLote, @idAlmacen, @cantidadInicial, 0, @idEstadoLote
        );

        -- 6) Insertar en HistorialesStock (movimiento de ingreso; idHistorialStock es IDENTITY)
        INSERT INTO dbo.HistorialesStock
        (
            idLote, idEntidadSucursal, cantidadAfectada, idTipoOperacion, fechaActualiz
        )
        VALUES
        (
            @idLote, @idEntidadSucursal, @cantidadInicial, @idTipoOperacion, SYSUTCDATETIME()
        );

        -- 7) Evaluar reglas por SKU y devolver flags
        DECLARE @min int, @max int;
        SELECT @min = r.stockMin, @max = r.stockMax
        FROM dbo.ReglasStockPorSKU r
        WHERE r.idProductoSKU = @idProductoSKU;

        DECLARE @stockTotalSKU int;

        SELECT @stockTotalSKU = SUM(S.cantidadDisponible)
        FROM dbo.StocksLote S
        JOIN dbo.Lotes L ON L.idLote = S.idLote
        WHERE L.idProductoSKU = @idProductoSKU;

        SET @SuperaMax    = CASE WHEN @max IS NOT NULL AND @stockTotalSKU > @max THEN 1 ELSE 0 END;
        SET @QuedaBajoMin = CASE WHEN @min IS NOT NULL AND @stockTotalSKU < @min THEN 1 ELSE 0 END;

        COMMIT TRAN;

        -- Devolución informativa
        SELECT
            idLote          = @idLote,
            stockTotalSKU   = @stockTotalSKU,
            superaMax       = @SuperaMax,
            quedaBajoMin    = @QuedaBajoMin;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        DECLARE @msg nvarchar(4000) = ERROR_MESSAGE();
        RAISERROR(@msg, 16, 1);
        RETURN;
    END CATCH
END

GO

