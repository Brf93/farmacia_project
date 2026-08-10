CREATE PROCEDURE [dbo].[SP_AltaLogEmpresa]
    @idTipoEntidad INT,            -- el tipo que corresponde a "Log stica/Empresa"
    @CUIT          NVARCHAR(50),
    @razonSocial   NVARCHAR(120)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        -- Validaciones b sicas
        IF @razonSocial IS NULL OR LTRIM(RTRIM(@razonSocial)) = N''
            THROW 50001, 'La raz n social es obligatoria.', 1;

        IF @CUIT IS NULL OR LTRIM(RTRIM(@CUIT)) = N''
            THROW 50004, 'El CUIT es obligatorio.', 1;

        -- (opcional) chequeo de existencia del tipo de entidad
        IF NOT EXISTS (
            SELECT 1
            FROM dbo.TiposEntidades WITH (UPDLOCK, HOLDLOCK)
            WHERE idTipoEntidad = @idTipoEntidad
        )
            THROW 50003, 'El idTipoEntidad no existe en TiposEntidades.', 1;

        -- Unicidad de CUIT (bloqueo para evitar carreras)
        IF EXISTS (
            SELECT 1
            FROM dbo.LogisticaEmpresas WITH (UPDLOCK, HOLDLOCK)
            WHERE CUIT = LTRIM(RTRIM(@CUIT))
        )
            THROW 50005, 'El CUIT ya existe en LogisticaEmpresas.', 1;

        -- 1) Creo la Entidad base
        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad);

        DECLARE @idEntidad INT = SCOPE_IDENTITY();

        -- 2) Creo la empresa de log stica usando el mismo ID
        INSERT INTO dbo.LogisticaEmpresas (idEntidadEmpresaLog, CUIT, estado, razonSocial)
        VALUES (
            @idEntidad,
            LTRIM(RTRIM(@CUIT)),
			1,
            LTRIM(RTRIM(@razonSocial))
        );

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        -- Manejo de errores y rollback
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END

GO

