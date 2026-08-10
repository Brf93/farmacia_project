 CREATE PROCEDURE [dbo].[sp_AltaListaPrecioProveedor]
    @nombreLista          VARCHAR(40),
    @fechaInicioVigencia  DATETIME,
    @fechaFinVigencia     DATETIME,
    @estado               BIT,
    @Detalles             dbo.TVP_DetalleListaProv READONLY,
    @idListaCreada        INT OUTPUT   -- devuelve idListaOrigen / idListaPreciosProveedor
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRAN;

        /* Validaciones básicas */
        IF @nombreLista IS NULL OR LTRIM(RTRIM(@nombreLista)) = ''
            THROW 51010, 'Debe indicar nombre de lista.', 1;

        IF @fechaInicioVigencia IS NULL OR @fechaFinVigencia IS NULL
            THROW 51011, 'Las fechas de vigencia son obligatorias.', 1;

        IF @fechaFinVigencia <= @fechaInicioVigencia
            THROW 51012, 'fechaFinVigencia debe ser mayor que fechaInicioVigencia.', 1;

        IF NOT EXISTS (SELECT 1 FROM @Detalles)
            THROW 51013, 'Debe incluir al menos un detalle en @Detalles.', 1;

        /* Validar que los SKUs existan */
        IF EXISTS (
            SELECT 1
            FROM @Detalles d
            LEFT JOIN dbo.ProductosSKU p ON p.idProductoSKU = d.idProductoSKU
            WHERE p.idProductoSKU IS NULL
        )
            THROW 51014, 'Alguno de los idProductoSKU no existe en ProductosSKU.', 1;

        /* 1) Insertar en ListasOrigen (IDENTITY) y capturar id */
        INSERT INTO dbo.ListasOrigen (nombreLista)
        VALUES (@nombreLista);  -- idListaOrigen es IDENTITY según tu cambio

        SET @idListaCreada = SCOPE_IDENTITY();

        /* 2) Insertar cabecera en ListaPreciosProveedor (NO IDENTITY):
              se usa el mismo id devuelto por ListasOrigen */
        INSERT INTO dbo.ListaPreciosProveedor
            (idListaPreciosProveedor, fechaInicioVigencia, fechaFinVigencia, estado)
        VALUES
            (@idListaCreada, @fechaInicioVigencia, @fechaFinVigencia, @estado);

        /* 3) Insertar detalles
              - idDetalleListaProveedor no es IDENTITY → generar correlativos seguros
              - idDivisa = 1 (requerimiento)
        */
        DECLARE @baseDet INT;

        SELECT @baseDet = ISNULL(MAX(dlp.idDetalleListaProveedor), 0)
        FROM dbo.detallesListaProveedor dlp WITH (UPDLOCK, HOLDLOCK);  -- lock para concurrencia

        ;WITH Det AS
        (
            SELECT
                d.idProductoSKU,
                d.precioCostoProvNeto,
                rn = ROW_NUMBER() OVER (ORDER BY (SELECT 1))
            FROM @Detalles d
        )
        INSERT INTO dbo.detallesListaProveedor
        (
            idListaPreciosProveedor,
            idProductoSKU,
            precioCostoProvNeto,
            idDivisa
        )
        SELECT

            @idListaCreada,
            idProductoSKU,
            precioCostoProvNeto,
            1   -- idDivisa fijo
        FROM Det;

        COMMIT TRAN;

        /* Resultado informativo */
        SELECT
            idListaOrigen_ListaProveedor = @idListaCreada,
            itemsCreados = (SELECT COUNT(*) FROM @Detalles);

    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        DECLARE @msg NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@msg, 16, 1);
        RETURN;
    END CATCH
END

GO

