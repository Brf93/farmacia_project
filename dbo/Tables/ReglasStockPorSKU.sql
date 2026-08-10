CREATE TABLE [dbo].[ReglasStockPorSKU] (
    [idReglasStock] INT IDENTITY (1, 1) NOT NULL,
    [idProductoSKU] INT NOT NULL,
    [stockMin]      INT NOT NULL,
    [stockMax]      INT NOT NULL,
    CONSTRAINT [PK__ReglasSo__BFE0777158FD542F] PRIMARY KEY CLUSTERED ([idReglasStock] ASC),
    CONSTRAINT [CK_stockMinReglas] CHECK ([stockMin]<[stockMax]),
    CONSTRAINT [FK__ReglasSot__idPro__4336F4B9] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU])
);


GO

