

CREATE PROCEDURE [dbo].[SP_AltaCentroMedico]
    @nomCentroMedico VARCHAR(120),
    @idTipoEntidad INT
AS
BEGIN
    SET NOCOUNT ON;


    BEGIN TRY
        BEGIN TRAN;


        IF @nomCentroMedico IS NULL OR LTRIM(RTRIM(@nomCentroMedico)) = ''
        BEGIN
            THROW 51001, 'El nombre del centro médico es obligatorio.', 1;
        END;


        IF EXISTS (SELECT 1 FROM dbo.CentrosMedicos WHERE nomCentroMedico = LTRIM(RTRIM(@nomCentroMedico)))
        BEGIN
            THROW 51002, 'Ya existe un centro médico con ese nombre.', 1;
        END;

 
        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad);

        DECLARE @idEntidad INT = SCOPE_IDENTITY();


        INSERT INTO dbo.CentrosMedicos (idCentroMedico, nomCentroMedico)
        VALUES (@idEntidad, LTRIM(RTRIM(@nomCentroMedico)));

        COMMIT TRAN;
         
    END TRY

    BEGIN CATCH
        -- Manejo de errores y rollback
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END;

GO

