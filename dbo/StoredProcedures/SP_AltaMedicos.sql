CREATE PROCEDURE [dbo].[SP_AltaMedicos]
    -- Se define el Tipo de Entidad 7 (Médico) por defecto para este SP.
    @idTipoEntidad       INT,
    @nomMedico           VARCHAR(120),
    @apeMedico           VARCHAR(120),
	@matriculaNro        VARCHAR(50),
	@especialidad		 varchar(50),
    @idTipoIdFiscal      INT,
    @nroFiscal           VARCHAR(20)
	

AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        -- (A) VALIDACIONES BÁSICAS
        
        -- 1. Validar Nombre
        IF @nomMedico IS NULL OR LTRIM(RTRIM(@nomMedico)) = ''
        BEGIN
            THROW 50001, 'El nombre del médico es obligatorio.', 1;
        END;

        -- 2. Validar Apellido
        IF @apeMedico IS NULL OR LTRIM(RTRIM(@apeMedico)) = ''
        BEGIN
            THROW 50002, 'El apellido del médico es obligatorio.', 1;
        END;

        -- 3. Validar Matrícula (Campo específico y obligatorio para Médicos)
        IF @matriculaNro IS NULL OR LTRIM(RTRIM(@matriculaNro)) = ''
        BEGIN
            THROW 50003, 'El número de matrícula es obligatorio.', 1;
        END;
        
        -- 4. Validar Tipo de Identificación Fiscal
        IF NOT EXISTS (SELECT 1 FROM dbo.TiposIdFiscal WHERE idTipoIdFiscal = @idTipoIdFiscal)
        BEGIN
            THROW 50004, 'El Tipo de Identificación Fiscal no existe.', 1;
        END;

        -- (B) Creo la Entidad base
        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad);

        DECLARE @idEntidad INT = SCOPE_IDENTITY();

        -- (C) Creo el Médico (usa el idEntidad como idMedico)
        INSERT INTO dbo.Medicos (
		idMedico,
		nomMedico,
		apeMedico,
		matriculaNro,
		especialidad,
		idTipoFiscal,
		nroFiscal,
        fechaAlta,
        estado
        )
        VALUES (
		@idEntidad,
		LTRIM(RTRIM(@nomMedico)),
		LTRIM(RTRIM(@apeMedico)),
		LTRIM(RTRIM(@matriculaNro)),
		LTRIM(RTRIM(@especialidad)),
		@idTipoIdFiscal,
		LTRIM(RTRIM(@nroFiscal)),
        GETDATE(),
        1
        );

        COMMIT TRAN;
    
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END

GO

