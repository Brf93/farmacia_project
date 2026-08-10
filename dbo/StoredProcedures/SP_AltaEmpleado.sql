CREATE PROCEDURE [dbo].[SP_AltaEmpleado]
    @idTipoEntidad INT,
    @idTipoIdFiscal int,
    @nroFiscal VARCHAR(20),
    @nomEmp VARCHAR(120),
    @apeEmp VARCHAR(120),
    @fechaNacimiento date,
    @idTipoEmpleado int
AS

BEGIN
    SET NOCOUNT ON

    BEGIN TRY
        BEGIN TRAN

        IF @nroFiscal IS NULL OR LTRIM(RTRIM(@nroFiscal)) = ''
        BEGIN
            THROW 50001, 'La el nro fiscal es obligatorio.', 1;
        END;

        IF @nomEmp IS NULL OR LTRIM(RTRIM(@nomEmp)) = ''
        BEGIN
            THROW 50001, 'El nombre del empleado es obligatorio.', 1;
        END;

        IF @apeEmp IS NULL OR LTRIM(RTRIM(@apeEmp)) = ''
        BEGIN
            THROW 50001, 'El apellido del empleado es obligatorio.', 1;
        END;

        IF @fechaNacimiento IS NULL OR LTRIM(RTRIM(@fechaNacimiento)) = ''
        BEGIN
            THROW 50001, 'La fecha de nacimniento es obligatoria.', 1;
        END;

        IF NOT EXISTS (SELECT 1 FROM dbo.TiposEntidades WITH (UPDLOCK, HOLDLOCK) WHERE idTipoEntidad = @idTipoEntidad)
        BEGIN
            THROW 50003, 'El idTipoEntidad no existe en TiposEntidades.', 1;
        END;

        IF NOT EXISTS (SELECT 1 FROM dbo.TiposIdFiscal WITH (UPDLOCK, HOLDLOCK) WHERE idTipoIdFiscal = @idTipoIdFiscal)
        BEGIN
            THROW 50003, 'El idTipoIdFiscal no existe en idTipoIdFiscal.', 1;
        END;
        
        IF NOT EXISTS (SELECT 1 FROM dbo.TiposEmpleados WITH (UPDLOCK, HOLDLOCK) WHERE idTipo = @idTipoEmpleado)
        BEGIN
            THROW 50003, 'El idTipoEmpleado no existe en TiposEmpleado.', 1;
        END;
        IF EXISTS (SELECT 1 FROM dbo.Empleados WITH (UPDLOCK, HOLDLOCK) WHERE nroFiscal = @nroFiscal)
        BEGIN
            THROW 50003, 'El nroFiscal ya existe en la tabla empleados.', 1;
        END;

        -- (B) Creo la Entidad base (padre)
        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad)

        DECLARE @idEntidad INT = SCOPE_IDENTITY();

        -- (C) Creo la Organización (usa el idEntidad como idOrganizacion)
        INSERT INTO dbo.Empleados
        VALUES (@idEntidad,@idTipoIdFiscal
        ,LTRIM(RTRIM(@nomEmp))
        ,LTRIM(RTRIM(@apeEmp))
        ,@idTipoEmpleado
        ,1
        ,@nroFiscal
        ,GETDATE()
        ,@fechaNacimiento)

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        -- Manejo de errores y rollback
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END

GO

