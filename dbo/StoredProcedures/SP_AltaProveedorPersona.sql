CREATE PROCEDURE [dbo].[SP_AltaProveedorPersona]
    @idTipoEntidad INT,            
    @idTipoIdFiscal int,
	@nroFiscal varchar(20),
	@nomProv varchar(120),
	@apeProv varchar(120),
	@cuit_cuil varchar(20)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRAN;

        IF @nomProv IS NULL OR LTRIM(RTRIM(@nomProv)) = ''
        BEGIN
            THROW 50002, 'El nombre es obligatorio.', 1;
        END

        IF @apeProv IS NULL OR LTRIM(RTRIM(@apeProv)) = ''
        BEGIN
            THROW 50003, 'El apellido es obligatorio.', 1;
        END

        IF @nroFiscal IS NULL OR LTRIM(RTRIM(@nroFiscal)) = ''
        BEGIN
            THROW 50004, 'El número de documento es obligatorio.', 1;
        END

        -- 4. Validar Tipo de Identificación Fiscal
        IF NOT EXISTS (SELECT 1 FROM dbo.TiposIdFiscal WHERE idTipoIdFiscal = @idTipoIdFiscal)
        BEGIN
            THROW 50004, 'El Tipo de Identificación Fiscal no existe.', 1;
        END;

        IF EXISTS (SELECT 1 FROM dbo.ProveedoresPersonas WHERE nroFiscal = @nroFiscal)
        BEGIN
            THROW 50004, 'Ya existe un registro con este nroFiscal', 1;
        END;


        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad);

        DECLARE @idEntidad INT = SCOPE_IDENTITY();

        INSERT INTO [dbo].[ProveedoresPersonas] (
            idProveedorPersona,          
            idTipoIdFiscal,
			nroFiscal,
            nomProv,
            apeProv,
            estado,
            CUIT_CUIL,
            fechaAlta
        )
        VALUES (
            @idEntidad,
			@idTipoIdFiscal,
			ltrim(RTRIM(@nroFiscal)),
            ltrim(RTRIM(@nomProv)),
			LTRIM(RTRIM(@apeProv)),
			1,
			LTRIM(RTRIM(@cuit_cuil)),
			getdate()
        );

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END

GO

