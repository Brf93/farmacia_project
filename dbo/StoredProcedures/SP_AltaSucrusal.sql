
CREATE   PROCEDURE [dbo].[SP_AltaSucrusal]
    @idTipoEntidad   INT,
    @nomSucursal     VARCHAR(120),
    -- salidas útiles
    @idSucursal_out      INT     = NULL OUTPUT,
    @idPuntoVenta_out    INT     = NULL OUTPUT,
    @codigoPV_out        CHAR(4) = NULL OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRAN;

        -- Validación
        IF @nomSucursal IS NULL OR LTRIM(RTRIM(@nomSucursal)) = ''
            THROW 50001, 'El nombre de la sucursal es obligatorio.', 1;  -- mismo mensaje que tu SP base. :contentReference[oaicite:3]{index=3}

        /* 1) Alta de Entidad base de la sucursal */
        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad);

        DECLARE @idEntidad INT = SCOPE_IDENTITY();

        /* 2) Alta en Sucursales (usa idEntidad como idSucursal) */
        INSERT INTO dbo.Sucursales (idSucursal, nomSucursal)
        VALUES (@idEntidad, LTRIM(RTRIM(@nomSucursal)));  -- estructura real. :contentReference[oaicite:4]{index=4}

        SET @idSucursal_out = @idEntidad;

        /* 3) Alta de Punto de Venta único (4 dígitos, desde 0001)
               - Bloqueo UPDLOCK+HOLDLOCK para evitar colisiones concurrentes
               - Obtiene el mayor código actual y suma 1
        */
        DECLARE @siguiente INT;

        SELECT @siguiente = ISNULL(MAX(TRY_CAST([códigoPV] AS INT)), 0) + 1
        FROM dbo.PuntosDeVenta WITH (UPDLOCK, HOLDLOCK);  -- tabla real. :contentReference[oaicite:5]{index=5}

        DECLARE @codigoPV CHAR(4) = RIGHT('0000' + CAST(@siguiente AS VARCHAR(10)), 4);

        -- (Opcional) Evitar duplicado de PV por sucursal, por si reintentan
        IF EXISTS (SELECT 1 FROM dbo.PuntosDeVenta WHERE idEntidadSucursal = @idEntidad)
            THROW 50011, 'La sucursal ya tiene un Punto de Venta asignado.', 1;

        INSERT INTO dbo.PuntosDeVenta (idEntidadSucursal, [códigoPV], activo)
        VALUES (@idEntidad, @codigoPV, 1);  -- idPuntoVenta es IDENTITY

        SET @idPuntoVenta_out = SCOPE_IDENTITY();
        SET @codigoPV_out     = @codigoPV;

        COMMIT;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK;
        THROW;
    END CATCH
END

GO

