CREATE TABLE [dbo].[ProductosSKU] (
    [idProductoSKU]       INT          IDENTITY (1, 1) NOT NULL,
    [idProductoBase]      INT          NOT NULL,
    [SKU]                 VARCHAR (50) NOT NULL,
    [idTipoEnvase]        INT          NOT NULL,
    [contenidoCantidad]   INT          NOT NULL,
    [idUnidadContenido]   INT          NOT NULL,
    [requiereLote]        BIT          NOT NULL,
    [requiereVencimiento] BIT          NOT NULL,
    [esFEFO]              BIT          NOT NULL,
    [estado]              BIT          NOT NULL,
    CONSTRAINT [PK__Producto__9B60E5C23B1DF053] PRIMARY KEY CLUSTERED ([idProductoSKU] ASC),
    CONSTRAINT [CK_ProdSKU_ContenidoCantidad_Positive] CHECK ([contenidoCantidad]>(0)),
    CONSTRAINT [FK__Productos__idPro__536D5C82] FOREIGN KEY ([idProductoBase]) REFERENCES [dbo].[ProductosBase] ([idProductoBase]),
    CONSTRAINT [FK__Productos__idTip__546180BB] FOREIGN KEY ([idTipoEnvase]) REFERENCES [dbo].[TiposDeEnvases] ([idTipoEnvase]),
    CONSTRAINT [FK__Productos__idUni__5555A4F4] FOREIGN KEY ([idUnidadContenido]) REFERENCES [dbo].[UnidadesMedidaContenido] ([idUnidadContenido])
);


GO

