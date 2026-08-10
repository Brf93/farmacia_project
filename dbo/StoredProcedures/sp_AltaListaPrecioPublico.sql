CREATE   PROCEDURE [dbo].[sp_AltaListaPrecioPublico]
    @nombreListaPublico     VARCHAR(40),
    @fechaInicioVigencia    DATETIME,
    @fechaFinVigencia       DATETIME,
    @estado                 BIT,
    @idListaProveedorOrigen INT,          -- id en ListaPreciosProveedor a copiar
    @idListaPublicoCreada   INT OUTPUT    -- devuelve el id de ListasOrigen / ListaPreciosPublico
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRAN;

        /* Validaciones */
        IF @nombreListaPublico IS NULL OR LTRIM(RTRIM(@nombreListaPublico)) = ''
            THROW 52010, 'Debe indicar nombre de la lista pública.', 1;

        IF @fechaInicioVigencia IS NULL OR @fechaFinVigencia IS NULL
            THROW 52011, 'Las fechas de vigencia son obligatorias.', 1;

        IF @fechaFinVigencia <= @fechaInicioVigencia
            THROW 52012, 'fechaFinVigencia debe ser mayor que fechaInicioVigencia.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.ListaPreciosProveedor WHERE idListaPreciosProveedor = @idListaProveedorOrigen)
            THROW 52013, 'No existe la lista de proveedor origen indicada.', 1;  -- cabecera existe (estructura) :contentReference[oaicite:4]{index=4}

        IF NOT EXISTS (SELECT 1 FROM dbo.detallesListaProveedor WHERE idListaPreciosProveedor = @idListaProveedorOrigen)
            THROW 52014, 'La lista de proveedor origen no tiene detalles para copiar.', 1;  -- detalles existen (estructura) :contentReference[oaicite:5]{index=5}

        /* 1) Insertar en ListasOrigen y capturar id */
        INSERT INTO dbo.ListasOrigen (nombreLista)
        VALUES (@nombreListaPublico);  -- idListaOrigen se genera aquí según tu regla
        SET @idListaPublicoCreada = SCOPE_IDENTITY();    -- id nuevo
        -- Estructura de ListasOrigen en tu script: id + nombreLista
        -- (el id lo generás acá; usamos ese id como PK en ListaPreciosPublico). :contentReference[oaicite:6]{index=6}

        /* 2) Cabecera en ListaPreciosPublico (NO identity, usa el id de origen) */
        INSERT INTO dbo.ListaPreciosPublico
            (idListaPreciosPublico, fechaInicioVigencia, fechaFinVigencia, estado)
        VALUES
            (@idListaPublicoCreada, @fechaInicioVigencia, @fechaFinVigencia, @estado);  -- :contentReference[oaicite:7]{index=7}

        /* 3) Detalles: copiar de detallesListaProveedor con +40% */
        INSERT INTO dbo.detallesListaPublico
            (idListaPreciosPublico, idProductoSKU, precioVentaBruto, idDivisa)
        SELECT
            @idListaPublicoCreada,
            dlp.idProductoSKU,
            ROUND(dlp.precioCostoProvNeto * 1.40, 2)  AS precioVentaBruto,   -- +40%
            dlp.idDivisa
        FROM dbo.detallesListaProveedor dlp
        WHERE dlp.idListaPreciosProveedor = @idListaProveedorOrigen;         -- :contentReference[oaicite:8]{index=8}

        COMMIT TRAN;

        /* Salida informativa */
        SELECT
            idListaPublico     = @idListaPublicoCreada,
            itemsCopiados      = (SELECT COUNT(*) FROM dbo.detallesListaPublico WHERE idListaPreciosPublico = @idListaPublicoCreada),
            origenProveedor    = @idListaProveedorOrigen;

    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        DECLARE @msg NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@msg, 16, 1);
        RETURN;
    END CATCH
END

GO

