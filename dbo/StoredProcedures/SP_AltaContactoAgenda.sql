CREATE PROCEDURE [dbo].[SP_AltaContactoAgenda]
    @idEntidad INT,
    @idTipoContacto INT,
    @valorContacto VARCHAR(255) 
AS
BEGIN
    
    SET NOCOUNT ON;
   
    DECLARE @idNuevaAgenda INT;
    DECLARE @TipoContacto int;
    
    BEGIN TRY
        BEGIN TRAN;

        IF NOT EXISTS (SELECT 1 FROM dbo.Entidades WHERE idEntidad = @idEntidad)
        BEGIN
            THROW 50001, 'Error: La entidad especificada no existe.', 1;
        END;

        SELECT @TipoContacto = idTipoContacto FROM dbo.TiposDeContacto WHERE idTipoContacto = @idTipoContacto;
        IF @TipoContacto IS NULL
        BEGIN
            THROW 50002, 'Error: El tipo de contacto no es válido.', 1;
        END;

        IF @valorContacto IS NULL OR LTRIM(RTRIM(@valorContacto)) = ''
        BEGIN
            THROW 50003, 'Error: El valor del contacto (email o teléfono) no puede estar vacío.', 1;
        END;

        -- --- LÓGICA DE INSERCIÓN ---
        -- 1. Crear el registro principal en la tabla Agenda para obtener un nuevo ID
        INSERT INTO dbo.Agenda DEFAULT VALUES;

        -- 2. Capturar el ID recién generado
        SET @idNuevaAgenda = SCOPE_IDENTITY();

        -- 3. Insertar en la tabla de detalle correspondiente (Email o Teléfono)
        IF @TipoContacto = 2
        BEGIN
            INSERT INTO dbo.AgendasEmails (idAgendaMail, email)
            VALUES (@idNuevaAgenda, @valorContacto);
        END
        ELSE IF @TipoContacto IN (1,3)
        BEGIN
            INSERT INTO dbo.AgendasTelefonos (idAgendaTel, telefono)
            VALUES (@idNuevaAgenda, @valorContacto);
        END
        ELSE
        BEGIN
            -- Si en el futuro se agrega otro tipo de contacto, esto evitará errores
            THROW 50004, 'Error: Tipo de contacto no soportado por este procedimiento.', 1;
        END;

        -- 4. Vincular la nueva agenda con la entidad
        INSERT INTO dbo.AgendasEntidades (idEntidad, idTipoContacto, idAgenda)
        VALUES (@idEntidad, @idTipoContacto, @idNuevaAgenda);

        -- Si todo se ejecutó sin errores, confirma los cambios
        COMMIT TRAN;
        PRINT 'Agenda creada y vinculada exitosamente con idAgenda: ' + CAST(@idNuevaAgenda AS VARCHAR);

    END TRY
    BEGIN CATCH
        -- Si ocurre cualquier error, deshace todos los cambios
        IF @@TRANCOUNT > 0
            ROLLBACK TRAN;

        -- Muestra el mensaje de error original
        THROW;
    END CATCH
END;

GO

