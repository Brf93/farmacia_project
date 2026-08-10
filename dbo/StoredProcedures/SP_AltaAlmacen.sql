CREATE PROCEDURE [dbo].[SP_AltaAlmacen]
    @nombreAlmacen VARCHAR(120),
    @idEntidadSucursal INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRAN;

        IF @nombreAlmacen IS NULL OR LTRIM(RTRIM(@nombreAlmacen)) = ''
        BEGIN
            THROW 50001, 'Error: El nombre del almacén es obligatorio.', 1;
        END;

        -- 2. Validar que la sucursal (entidad) exista y sea del tipo correcto (idTipoEntidad = 4).
        IF NOT EXISTS (SELECT 1 FROM dbo.Entidades WHERE idEntidad = @idEntidadSucursal AND idTipoEntidad = 4)
        BEGIN
            THROW 50002, 'Error: La sucursal especificada no existe o no es una entidad de tipo Sucursal.', 1;
        END;

        -- 3. (Opcional pero recomendado) Validar que no exista otro almacén con el mismo nombre en la misma sucursal.
        IF EXISTS (SELECT 1 FROM dbo.Almacenes WHERE nombreAlmacen = LTRIM(RTRIM(@nombreAlmacen)) AND idEntidadSucursal = @idEntidadSucursal)
        BEGIN
            THROW 50003, 'Error: Ya existe un almacén con ese nombre en esta sucursal.', 1;
        END;

        INSERT INTO dbo.Almacenes (nombreAlmacen, idEntidadSucursal)
        VALUES (LTRIM(RTRIM(@nombreAlmacen)), @idEntidadSucursal);

        COMMIT TRAN;
        PRINT 'Almacén "' + @nombreAlmacen + '" creado exitosamente para la sucursal ID ' + CAST(@idEntidadSucursal AS VARCHAR) + '.';

    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END;

GO

