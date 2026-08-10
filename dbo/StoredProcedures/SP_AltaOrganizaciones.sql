CREATE PROCEDURE [dbo].[SP_AltaOrganizaciones]
    @idTipoEntidad   INT,             -- el tipo correspondiente a "Organización" en tu catálogo
    @razonSocial     VARCHAR(120),
    @idPais          INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        -- (A) Validaciones básicas (podés endurecerlas si querés)
        IF @razonSocial IS NULL OR LTRIM(RTRIM(@razonSocial)) = ''
        BEGIN
            THROW 50001, 'La razón social es obligatoria.', 1;
        END;

        IF NOT EXISTS (SELECT 1 FROM dbo.Paises WITH (UPDLOCK, HOLDLOCK) WHERE idPais = @idPais)
        BEGIN
            THROW 50002, 'El idPais no existe en Paises.', 1;
        END;

        IF NOT EXISTS (SELECT 1 FROM dbo.TiposEntidades WITH (UPDLOCK, HOLDLOCK) WHERE idTipoEntidad = @idTipoEntidad)
        BEGIN
            THROW 50003, 'El idTipoEntidad no existe en TiposEntidades.', 1;
        END;

        -- (B) Creo la Entidad base (padre)
        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad);

        DECLARE @idEntidad INT = SCOPE_IDENTITY();

        -- (C) Creo la Organización (usa el idEntidad como idOrganizacion)
        INSERT INTO dbo.Organizaciones
        VALUES (@idEntidad, LTRIM(RTRIM(@razonSocial)), @idPais,1);

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END

GO

