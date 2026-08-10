CREATE PROCEDURE [dbo].[SP_AltaAfiliado]
    @idEntidadCliente INT,
    @idObraSocial INT,
    @nroAfiliado INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        -- 1. Validar que el cliente (la entidad) exista y sea de tipo Cliente (idTipoEntidad = 1)
        IF NOT EXISTS (SELECT 1 FROM dbo.Entidades WHERE idEntidad = @idEntidadCliente AND idTipoEntidad = 1)
        BEGIN
            THROW 50001, 'Error: El cliente especificado no existe o no es una entidad de tipo Cliente.', 1;
        END;

        -- 2. Validar que la obra social exista
        IF NOT EXISTS (SELECT 1 FROM dbo.obrasSociales WHERE idObraSocial = @idObraSocial)
        BEGIN
            THROW 50002, 'Error: La obra social especificada no existe.', 1;
        END;

        -- 3. Validar que el número de afiliado no se repita
        IF EXISTS (SELECT 1 FROM dbo.Afiliados WHERE nroAfiliado = @nroAfiliado)
        BEGIN
            THROW 50003, 'Error: El número de afiliado ya existe en la base de datos.', 1;
        END;
        
        -- 4. Validar que un cliente no esté afiliado dos veces a la misma obra social
        IF EXISTS (SELECT 1 FROM dbo.Afiliados WHERE idEntidadCliente = @idEntidadCliente AND idObraSocial = @idObraSocial)
        BEGIN
            THROW 50004, 'Error: El cliente ya se encuentra afiliado a esa obra social.', 1;
        END;

        -- 5. Insertar el nuevo afiliado
        INSERT INTO dbo.Afiliados (idObraSocial, idEntidadCliente, nroAfiliado)
        VALUES (@idObraSocial, @idEntidadCliente, @nroAfiliado);

        COMMIT TRAN;


    END TRY
    BEGIN CATCH
        -- Si algo falla, deshacer los cambios
        IF @@TRANCOUNT > 0
            ROLLBACK TRAN;
        -- Mostrar el error que ocurrió
        THROW;
    END CATCH
END;

GO

