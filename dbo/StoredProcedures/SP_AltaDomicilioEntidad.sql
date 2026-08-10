create PROCEDURE [dbo].[SP_AltaDomicilioEntidad]
    @idEntidad        INT,
    @idTipoDomicilio  INT,
    @calleNombre      VARCHAR(120),
    @calleNumero      INT,
    @dpto             VARCHAR(20)  = NULL,
    @codigoPostal     VARCHAR(10),
    @idCiudad         INT,
    @Barrio           VARCHAR(50)  = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        -- Validaciones b sicas
        IF @idEntidad IS NULL OR @idEntidad <= 0
            THROW 61001, 'idEntidad debe ser > 0.', 1;

        IF @idTipoDomicilio IS NULL OR @idTipoDomicilio <= 0
            THROW 61002, 'idTipoDomicilio debe ser > 0.', 1;

        IF @calleNombre IS NULL OR LTRIM(RTRIM(@calleNombre)) = ''
            THROW 61003, 'calleNombre es obligatorio.', 1;

        IF @calleNumero IS NULL OR @calleNumero <= 0
            THROW 61004, 'calleNumero debe ser > 0.', 1;

        IF @codigoPostal IS NULL OR LTRIM(RTRIM(@codigoPostal)) = ''
            THROW 61005, 'codigoPostal es obligatorio.', 1;

        IF @idCiudad IS NULL OR @idCiudad <= 0
            THROW 61006, 'idCiudad debe ser > 0.', 1;

        -- Inserto el domicilio sin especificar el IDENTITY
        INSERT INTO dbo.Domicilios
            (idTipoDomicilio, calleNombre, calleNumero, dpto, codigoPostal, idCiudad, Barrio)
        VALUES
            (@idTipoDomicilio, LTRIM(RTRIM(@calleNombre)), @calleNumero,
             NULLIF(LTRIM(RTRIM(@dpto)),''), LTRIM(RTRIM(@codigoPostal)), @idCiudad, NULLIF(LTRIM(RTRIM(@Barrio)), ''));

        DECLARE @idDomicilio INT = SCOPE_IDENTITY(); -- recupera el  ltimo id generado autom ticamente

        INSERT INTO dbo.DomiciliosEntidades (idDomicilio, idEntidad, estado)
        VALUES (@idDomicilio, @idEntidad, 1);

        COMMIT TRAN;

        SELECT @idDomicilio AS idDomicilioCreado, @idEntidad AS idEntidadVinculada;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;

        THROW;
    END CATCH
END

GO

