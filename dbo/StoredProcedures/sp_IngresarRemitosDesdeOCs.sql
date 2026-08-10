CREATE   PROCEDURE [dbo].[sp_IngresarRemitosDesdeOCs]
    @RemitosOC       dbo.TVP_RemitosOC READONLY,   -- lista de OCs a remitar
    @ptoEmision      INT = 1,                      -- punto de emisión (por defecto 1)
    @idTipoRemito    INT = 1,                      -- 1 = Compra  (catálogo)  :contentReference[oaicite:5]{index=5}
    @idClaseRemito   INT = 1,                      -- 1 = A       (catálogo)  :contentReference[oaicite:6]{index=6}
    @diasVencimiento INT = 30                      -- Emisión + N días
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRAN;

        /* Validaciones básicas */
        IF NOT EXISTS (SELECT 1 FROM @RemitosOC)
            THROW 54001, 'Debe proveer al menos un idOrdenCompra en @RemitosOC.', 1;

        /* Todos los OCs deben existir y tener su par proveedor/sucursal */
        IF EXISTS (
            SELECT 1
            FROM @RemitosOC r
            LEFT JOIN dbo.OrdenesDeCompra oc ON oc.idOrdenCompra = r.idOrdenCompra
            WHERE oc.idOrdenCompra IS NULL
        )
            THROW 54002, 'Algún idOrdenCompra no existe en OrdenesDeCompra.', 1;  -- OCs reales provistos.  :contentReference[oaicite:7]{index=7}

        /* Opcional: exigir que el OC tenga detalles */
        IF EXISTS (
            SELECT 1
            FROM @RemitosOC r
            LEFT JOIN dbo.DetallesOc d ON d.idOrdenCompra = r.idOrdenCompra
            WHERE d.idOrdenCompra IS NULL
        )
            THROW 54003, 'Algún idOrdenCompra no tiene detalles en DetallesOc.', 1;   -- estructura real. :contentReference[oaicite:8]{index=8}

        /* idCondicionIVA fijo = 1 (existe en catálogo) */
        DECLARE @idCondicionIVA INT = 1;   -- Responsable Inscripto. :contentReference[oaicite:9]{index=9}

        /* Numeración segura por ptoEmision */
        DECLARE @baseNro INT;
        SELECT @baseNro = ISNULL(MAX(nroRemito), 0)
        FROM dbo.remitos WITH (UPDLOCK, HOLDLOCK)
        WHERE ptoEmision = @ptoEmision;

        /* Preparar los datos a insertar con nro correlativo */
        ;WITH OCs AS
        (
            SELECT 
                r.idOrdenCompra,
                ISNULL(NULLIF(LTRIM(RTRIM(r.leyenda)), ''), CONCAT('Remito OC #', r.idOrdenCompra)) AS leyenda,
                ROW_NUMBER() OVER (ORDER BY r.idOrdenCompra) AS rn
            FROM @RemitosOC r
        ),
        Datos AS
        (
            SELECT 
                @idTipoRemito  AS idTipoRemito,
                @idClaseRemito AS idClaseRemito,
                @ptoEmision    AS ptoEmision,
                (@baseNro + rn) AS nroRemito,
                oc.idEntidadProveedor,
                oc.idEntidadSucursal,
                CAST(GETDATE() AS DATE) AS fechaEmision,
                DATEADD(DAY, @diasVencimiento, CAST(GETDATE() AS DATE)) AS fechaVencimiento,
                @idCondicionIVA AS idCondicionIVA,
                o.leyenda,
                o.idOrdenCompra
            FROM OCs o
            JOIN dbo.OrdenesDeCompra oc
              ON oc.idOrdenCompra = o.idOrdenCompra       -- respeta paridad proveedor/sucursal del OC
        )
        INSERT INTO dbo.remitos
        (idTipoRemito, idClaseRemito, ptoEmision, nroRemito,
         idEntidadProveedor, idEntidadSucursal, fechaEmision, fechaVencimiento,
         idCondicionIVA, leyenda, idOrdenCompra)
        SELECT *
        FROM Datos;

        COMMIT;

        /* Devuelvo los remitos generados (últimos N por ptoEmision) */
        SELECT TOP (SELECT COUNT(*) FROM @RemitosOC) *
        FROM dbo.remitos
        WHERE ptoEmision = @ptoEmision
        ORDER BY idRemito DESC;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK;
        DECLARE @msg NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@msg, 16, 1);
    END CATCH
END

GO

