
CREATE PROCEDURE [dbo].[SP_AltaObraSocial]
    @cuitObraSocial NVARCHAR(50), 
    @nomObraSocial NVARCHAR(120), 
    @idTipoEntidad INT            
AS
BEGIN
    SET NOCOUNT ON;

       BEGIN TRY
        BEGIN TRAN; -- Inicia la transacción
        
        IF @nomObraSocial IS NULL OR LTRIM(RTRIM(@nomObraSocial)) = ''
        BEGIN
            THROW 52001, 'El nombre de la obra social es obligatorio.', 1;
        END;
       
        IF @cuitObraSocial IS NULL OR LTRIM(RTRIM(@cuitObraSocial)) = ''
        BEGIN
            THROW 52003, 'El CUIT de la obra social es obligatorio.', 1;
        END;

        IF EXISTS (SELECT 1 FROM dbo.obrasSociales WHERE nomObraSocial = LTRIM(RTRIM(@nomObraSocial)))
        BEGIN
            THROW 52002, 'Ya existe una obra social con ese nombre.', 1;
        END;


        IF EXISTS (SELECT 1 FROM dbo.obrasSociales WHERE cuitObraSocial = LTRIM(RTRIM(@cuitObraSocial)))
        BEGIN
            THROW 52004, 'Ya existe una obra social con ese CUIT.', 1;
        END;
   
        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad);

        DECLARE @idEntidad INT = SCOPE_IDENTITY();

        INSERT INTO dbo.obrasSociales (idObraSocial, cuitObraSocial, nomObraSocial,fechaAlta)
        VALUES (@idEntidad, LTRIM(RTRIM(@cuitObraSocial)),LTRIM(RTRIM(@nomObraSocial)),getdate());

        COMMIT TRAN;
    END TRY

    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END;

GO

