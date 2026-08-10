CREATE TABLE [dbo].[productosDescuento] (
    [idDescuento]   INT NOT NULL,
    [idProductoSKU] INT NOT NULL,
    PRIMARY KEY CLUSTERED ([idDescuento] ASC),
    CONSTRAINT [FK__productos__idDes__30592A6F] FOREIGN KEY ([idDescuento]) REFERENCES [dbo].[descuentos] ([idDescuento]),
    CONSTRAINT [FK__productos__idPro__314D4EA8] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU])
);


GO

