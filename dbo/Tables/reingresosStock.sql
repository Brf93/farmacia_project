CREATE TABLE [dbo].[reingresosStock] (
    [idValidacionReIngreso] INT NOT NULL,
    [idStockLote]           INT NOT NULL,
    PRIMARY KEY CLUSTERED ([idValidacionReIngreso] ASC),
    CONSTRAINT [FK__reingreso__idSto__595B4002] FOREIGN KEY ([idStockLote]) REFERENCES [dbo].[StocksLote] ([idStockLote]),
    CONSTRAINT [FK__reingreso__idVal__54968AE5] FOREIGN KEY ([idValidacionReIngreso]) REFERENCES [dbo].[validacionesReIngreso] ([idValidacionReIngreso])
);


GO

