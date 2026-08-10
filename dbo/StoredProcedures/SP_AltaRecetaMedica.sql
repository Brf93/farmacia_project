Create PROCEDURE [dbo].[SP_AltaRecetaMedica]
    @idEntidadMedico INT,
    @idEntidadCliente INT,
    @idObraSocial INT,
    @idEntidadCentroMedico INT,
    @idPrincipioActivo INT,
    @idFormaGalenica INT,
    @dxTLibre VARCHAR(120),
    @rpTLibre VARCHAR(120),
    @cantidadFormaGalenica INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @idNuevaReceta INT; -- La usaremos para informar el ID creado

    BEGIN TRY
        BEGIN TRAN;

        -- --- VALIDACIONES ---
        IF NOT EXISTS (SELECT 1 FROM dbo.Entidades WHERE idEntidad = @idEntidadMedico AND idTipoEntidad = 7)
            THROW 50001, 'Error: El Médico especificado no existe.', 1;
        IF NOT EXISTS (SELECT 1 FROM dbo.Entidades WHERE idEntidad = @idEntidadCliente AND idTipoEntidad = 1)
            THROW 50002, 'Error: El Cliente especificado no existe.', 1;
        IF NOT EXISTS (SELECT 1 FROM dbo.obrasSociales WHERE idObraSocial = @idObraSocial)
            THROW 50003, 'Error: La Obra Social especificada no existe.', 1;
        IF NOT EXISTS (SELECT 1 FROM dbo.CentrosMedicos WHERE idCentroMedico = @idEntidadCentroMedico)
            THROW 50004, 'Error: El Centro Médico especificado no existe.', 1;
        IF NOT EXISTS (SELECT 1 FROM dbo.PrincipiosActivos WHERE idPrincipioActivo = @idPrincipioActivo)
            THROW 50005, 'Error: El Principio Activo especificado no existe.', 1;
        IF NOT EXISTS (SELECT 1 FROM dbo.FormasGalenicas WHERE idFormaGalenica = @idFormaGalenica)
            THROW 50006, 'Error: La Forma Galénica especificada no existe.', 1;

        -- --- LÓGICA DE INSERCIÓN CORREGIDA ---
        -- Se elimina "idReceta" del INSERT, ya que es IDENTITY
        INSERT INTO dbo.RecetasMedicas (
            idEntidadMedico,
            idEntidadCliente,
            idObraSocial,
            idEntidadCentroMedico,
            dxTLibre,
            rpTLibre,
            idPrincipioActivo,
            cantidadFormaGalenica,
            idFormaGalenica
        )
        VALUES (
            @idEntidadMedico,
            @idEntidadCliente,
            @idObraSocial,
            @idEntidadCentroMedico,
            @dxTLibre,
            @rpTLibre,
            @idPrincipioActivo,
            @cantidadFormaGalenica,
            @idFormaGalenica
        );

        -- Capturamos el ID que la base de datos generó automáticamente
        SET @idNuevaReceta = SCOPE_IDENTITY();

        COMMIT TRAN;
        PRINT 'Receta médica creada exitosamente con ID: ' + CAST(@idNuevaReceta AS VARCHAR);

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRAN;
        THROW;
    END CATCH
END;

GO

