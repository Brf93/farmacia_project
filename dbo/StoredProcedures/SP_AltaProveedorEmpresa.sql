CREATE  PROCEDURE [dbo].[SP_AltaProveedorEmpresa]
    @idTipoEntidad INT,           
    @CUIT          NVARCHAR(50),
    @razonSocial   NVARCHAR(120)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

  
        IF @razonSocial IS NULL OR LTRIM(RTRIM(@razonSocial)) = ''
            THROW 51001, 'La razón social es obligatoria.', 1;

        IF @CUIT IS NULL OR LTRIM(RTRIM(@CUIT)) = ''
            THROW 51002, 'El CUIT es obligatorio.', 1;

        IF NOT EXISTS (
            SELECT 1
            FROM dbo.TiposEntidades WITH (UPDLOCK, HOLDLOCK)
            WHERE idTipoEntidad = @idTipoEntidad
        )
            THROW 51003, 'El idTipoEntidad no existe en TiposEntidades.', 1;

        IF EXISTS (
            SELECT 1
            FROM dbo.ProveedoresEmpresas WITH (UPDLOCK, HOLDLOCK)
            WHERE CUIT = LTRIM(RTRIM(@CUIT))
        )
            THROW 51004, 'El CUIT ya existe en ProveedoresEmpresas.', 1;

        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad);

        DECLARE @idEntidad INT = SCOPE_IDENTITY();

        INSERT INTO dbo.ProveedoresEmpresas (idProveedorEmpresa, CUIT, estado, razonSocial,fechaAlta)
        VALUES (
            @idEntidad,
            LTRIM(RTRIM(@CUIT)),
            1, 
            LTRIM(RTRIM(@razonSocial)),
            getdate()
        );

        COMMIT TRAN;

        SELECT @idEntidad AS idProveedorEmpresa;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END

GO

