CREATE PROCEDURE [dbo].[SP_AltaMedicamentoCompleto]
    -- Parámetros para ProductosBase
    @idMarca INT,
    @idCategoria INT,

    -- Parámetros para ProductosMedicamentos
    @idFormaGalenica INT,
    @idViaAdm INT,
    @idTipoVentaMed INT,
    @requiereFrio BIT,

    -- Parámetros para MedicamentosPrincipioActivo
    @idPrincipioActivo INT,
    @fuerzaCantidad DECIMAL(10, 2),
    @idUnidadFuerza INT,
    @densidadCantidad DECIMAL(10, 2),
    @idUnidadDensidad INT,

    -- Parámetros para ProductosSKU
    @SKU VARCHAR(50),
    @idTipoEnvase INT,
    @contenidoCantidad INT,
    @idUnidadContenido INT,

    -- Parámetros para SKUsCodBarras
    @idTipoCodBarra INT,
    @codigoBarra VARCHAR(50),
    @esPrimario BIT
AS
BEGIN
    SET NOCOUNT ON;

    -- Variables para capturar los nuevos IDs generados
    DECLARE @idProductoBase INT;
    DECLARE @idProductoSKU INT;

    BEGIN TRY
        BEGIN TRAN; -- Inicia la transacción

        -- --- VALIDACIONES PREVIAS (CRUCIAL PARA EVITAR ERRORES) ---
        IF NOT EXISTS (SELECT 1 FROM dbo.Marcas WHERE idMarca = @idMarca) THROW 50001, 'La marca no existe.', 1;
        IF NOT EXISTS (SELECT 1 FROM dbo.Categorias WHERE idCategoria = @idCategoria) THROW 50002, 'La categoría no existe.', 1;
        IF EXISTS (SELECT 1 FROM dbo.ProductosSKU WHERE SKU = @SKU) THROW 50003, 'El SKU ingresado ya existe.', 1;
        -- (Aquí podés agregar más validaciones para el resto de los IDs si querés)

        -- 1. Insertar en ProductosBase
        INSERT INTO dbo.ProductosBase (idMarca, idCategoria, fechaAlta, productoActivo)
        VALUES (@idMarca, @idCategoria, GETDATE(), 1);
        SET @idProductoBase = SCOPE_IDENTITY(); -- Captura el ID recién creado

        -- 2. Insertar en ProductosMedicamentos
        INSERT INTO dbo.ProductosMedicamentos (idProductoBase, idFormaGalenica, idViaAdm, idTipoVentaMed, requiereFrio)
        VALUES (@idProductoBase, @idFormaGalenica, @idViaAdm, @idTipoVentaMed, @requiereFrio);

        -- 3. Insertar en MedicamentosPrincipioActivo
        INSERT INTO dbo.MedicamentosPrincActivo (idProductoBase, idPrincipioActivo, fuerzaCantidad, idUnidadFuerza, densidadCantidad, idUnidadDensidad)
        VALUES (@idProductoBase, @idPrincipioActivo, @fuerzaCantidad, @idUnidadFuerza, @densidadCantidad, @idUnidadDensidad);

        -- 4. Insertar en ProductosSKU
        INSERT INTO dbo.ProductosSKU (idProductoBase, SKU, idTipoEnvase, contenidoCantidad, idUnidadContenido, requiereLote, requiereVencimiento, esFEFO, estado)
        VALUES (@idProductoBase, @SKU, @idTipoEnvase, @contenidoCantidad, @idUnidadContenido, 1, 1, 1, 1);
        SET @idProductoSKU = SCOPE_IDENTITY(); -- Captura el nuevo ID de SKU

        -- 5. Insertar en SKUsCodBarras
        INSERT INTO dbo.SKUsCodBarras (idProductoSKU, idTipoCodBarra, codigo,idTipoEmpaque, esPrimario)
        VALUES (@idProductoSKU, @idTipoCodBarra, @codigoBarra,1, @esPrimario);

        COMMIT TRAN; -- Si todo salió bien, confirma todos los cambios
   

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRAN; -- Si algo falló, deshace todo lo que se hizo dentro de la transacción
        THROW; -- Muestra el error que ocurrió
    END CATCH
END;

GO

