CREATE   PROCEDURE [dbo].[sp_AltaListaDescuentoOOSS_Transaccional]
    @Detalles dbo.TVP_DescuentosOOSS READONLY,   -- idDetalleListaPublico, idPlanObraSocial, porcentajeCobertura [,fechaFinVigencia fila]
    @fechaFinVigencia DATETIME,                  -- fin de vigencia del encabezado
    @idLista_out INT = NULL OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRAN;

        -- 1) Debe venir al menos un detalle
        IF NOT EXISTS (SELECT 1 FROM @Detalles)
            THROW 60010, 'Debe enviar al menos un detalle.', 1;

        -- 2) Duplicados dentro del mismo lote: mismo Plan/Detalle con % distintos
        IF EXISTS (
            SELECT 1
            FROM @Detalles d
            GROUP BY d.idPlanObraSocial, d.idDetalleListaPublico
            HAVING COUNT(DISTINCT d.porcentajeCobertura) > 1
        )
            THROW 60011, 'El mismo Plan/Detalle tiene porcentajes diferentes en el mismo lote.', 1;

        -- 3) Validaciones contra registros VIGENTES en BD
        DECLARE @hoy DATE = CAST(GETDATE() AS DATE);

        -- Conflicto: existe vigente con % distinto
        IF EXISTS (
            SELECT 1
            FROM @Detalles d
            JOIN dbo.DetallesPreciosProdOOSS x
              ON x.idPlanObraSocial = d.idPlanObraSocial
             AND x.idDetalleListaPublico = d.idDetalleListaPublico
            JOIN dbo.ListaPreciosDescuento l
              ON l.idListaPreciosDescuento = x.idListaPreciosDescuento
            WHERE l.estado = 1
              AND @hoy BETWEEN CAST(l.fechaInicioVigencia AS DATE) AND CAST(l.fechaFinVigencia AS DATE)
              AND x.porcentajeCobertura <> d.porcentajeCobertura
        )
            THROW 60012, 'Existe un Plan/Detalle vigente con porcentaje distinto.', 1;

        -- Duplicado exacto vigente
        IF EXISTS (
            SELECT 1
            FROM @Detalles d
            JOIN dbo.DetallesPreciosProdOOSS x
              ON x.idPlanObraSocial = d.idPlanObraSocial
             AND x.idDetalleListaPublico = d.idDetalleListaPublico
             AND x.porcentajeCobertura = d.porcentajeCobertura
            JOIN dbo.ListaPreciosDescuento l
              ON l.idListaPreciosDescuento = x.idListaPreciosDescuento
            WHERE l.estado = 1
              AND @hoy BETWEEN CAST(l.fechaInicioVigencia AS DATE) AND CAST(l.fechaFinVigencia AS DATE)
        )
            THROW 60013, 'Ya existe un Plan/Detalle/Porcentaje idéntico vigente.', 1;

        -- 4) Encabezado (IDENTITY)
        INSERT INTO dbo.ListaPreciosDescuento (fechaInicioVigencia, fechaFinVigencia, estado)
        VALUES (GETDATE(), @fechaFinVigencia, 1);

        SET @idLista_out = SCOPE_IDENTITY();

        -- 5) Detalles
        INSERT INTO dbo.DetallesPreciosProdOOSS
            (idListaPreciosDescuento, porcentajeCobertura, idPlanObraSocial, idDetalleListaPublico)
        SELECT
            @idLista_out,
            d.porcentajeCobertura,
            d.idPlanObraSocial,
            d.idDetalleListaPublico
        FROM @Detalles d;

        COMMIT;
        SELECT @idLista_out AS idListaPreciosDescuento;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK;
        DECLARE @msg NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@msg, 16, 1);
    END CATCH
END

GO

