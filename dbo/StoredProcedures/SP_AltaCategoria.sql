CREATE PROCEDURE [dbo].[SP_AltaCategoria]
    @nombreCategoria     Varchar(120),
    @esSubCategoria     bit = 0,
    @idPadreCategoria int = null
	
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        IF @nombreCategoria IS NULL OR LTRIM(RTRIM(@nombreCategoria)) = ''
        BEGIN
            THROW 50001, 'El nombre de la categoria es obligatorio.', 1;
        END;

        declare @idCategoria int

        INSERT INTO dbo.Categorias
        VALUES (@nombreCategoria);

        set @idCategoria = SCOPE_IDENTITY();

        IF @esSubCategoria = 1
        BEGIN

            IF NOT EXISTS (SELECT 1 FROM dbo.Categorias WHERE idCategoria = @idPadreCategoria)
            BEGIN
                THROW 50003, 'El padre categoria no existe.', 1;
            END;
            ELSE
            INSERT INTO [dbo].[CategoriasPadres]
            VALUES (@idCategoria,@idPadreCategoria)

        END

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        -- Manejo de errores y rollback
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END

GO

