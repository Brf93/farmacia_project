CREATE PROCEDURE [dbo].[SP_AltaCliente]
    @idTipoEntidad      INT,
    @nomCliente         VARCHAR(120),
    @apeCliente         VARCHAR(120),
    @idTipoIdFiscal     INT,
    @nroFiscal          VARCHAR(20),
    @fechaNacimiento    DATE
	
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        
        IF @nomCliente IS NULL OR LTRIM(RTRIM(@nomCliente)) = ''
        BEGIN
            THROW 50001, 'El nombre del cliente es obligatorio.', 1;
        END;

        IF @apeCliente IS NULL OR LTRIM(RTRIM(@apeCliente)) = ''
        BEGIN
            THROW 50002, 'El apellido del cliente es obligatorio.', 1;
        END;

        IF @nroFiscal IS NULL OR LTRIM(RTRIM(@nroFiscal)) = ''
        BEGIN
            THROW 50001, 'El nro fiscal es obligatorio.', 1;
        END;
        
        IF NOT EXISTS (SELECT 1 FROM dbo.TiposIdFiscal WHERE idTipoIdFiscal = @idTipoIdFiscal)
        BEGIN
            THROW 50003, 'El Tipo de Identificación Fiscal no existe.', 1;
        END;
        IF NOT EXISTS (SELECT 1 FROM dbo.TiposEntidades WITH (UPDLOCK, HOLDLOCK) WHERE idTipoEntidad = @idTipoEntidad)
        BEGIN
            THROW 50003, 'El idTipoEntidad no existe en TiposEntidades.', 1;
        END;


        INSERT INTO dbo.Entidades (idTipoEntidad)
        VALUES (@idTipoEntidad);

        DECLARE @idEntidad INT = SCOPE_IDENTITY();

        -- (C) Creo el Cliente (usa el idEntidad como idCliente)
        INSERT INTO dbo.Clientes (
            idCliente,
            idTipoIdFiscal,
            nroFiscal,
            nomCliente,
            apeCliente,
            estado,
            fechaAlta,
            fechaNacimiento
        )
        VALUES (
            @idEntidad,
            @idTipoIdFiscal,
            LTRIM(RTRIM(@nroFiscal)),
            LTRIM(RTRIM(@nomCliente)),
            LTRIM(RTRIM(@apeCliente)),
            1, -- Por defecto, el cliente está activo (estado = 1)
            GETDATE(), -- Fecha de alta actual
            @fechaNacimiento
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

