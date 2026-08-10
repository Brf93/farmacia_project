CREATE TABLE [dbo].[Lotes] (
    [idLote]                 INT          IDENTITY (1, 1) NOT NULL,
    [idProductoSKU]          INT          NOT NULL,
    [nroLote]                VARCHAR (50) NOT NULL,
    [fechaFabricacion]       DATETIME     NOT NULL,
    [fechaVencimiento]       DATETIME     NOT NULL,
    [fechaIngreso]           DATETIME     NOT NULL,
    [cantidadInicialProdSKU] INT          NOT NULL,
    [idUnidadDeMedida]       INT          NOT NULL,
    -- Nullable: un lote puede entrar sin remito de proveedor (carga inicial por migracion,
    -- ajuste por conteo fisico, donacion, produccion propia). El origen del movimiento
    -- se registra en HistorialesStock.idTipoOperacion.
    [idRemito]               INT          NULL,
    CONSTRAINT [PK__Lotes__1B91FFCB0E742209] PRIMARY KEY CLUSTERED ([idLote] ASC),
    CONSTRAINT [CK_CantidadInicialLote] CHECK ([cantidadInicialProdSKU]>(0)),
    CONSTRAINT [CK_Lotes_Fechas] CHECK ([fechaVencimiento]>[fechaFabricacion]),
    CONSTRAINT [FK__Lotes__idProduct__39AD8A7F] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__Lotes__idRemito__38B96646] FOREIGN KEY ([idRemito]) REFERENCES [dbo].[remitos] ([idRemito]),
    CONSTRAINT [FK__Lotes__idUnidadD__3AA1AEB8] FOREIGN KEY ([idUnidadDeMedida]) REFERENCES [dbo].[UnidadesDeMedida] ([idUnidadDeMedida])
);


GO

