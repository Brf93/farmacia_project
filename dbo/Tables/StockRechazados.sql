CREATE TABLE [dbo].[StockRechazados] (
    [idStockRechazo]  INT NOT NULL,
    [idLoteRechazado] INT NOT NULL,
    [idAlmacen]       INT NOT NULL,
    [cantidad]        INT NULL,
    [idEstado]        INT NOT NULL,
    PRIMARY KEY CLUSTERED ([idStockRechazo] ASC),
    CONSTRAINT [CK_cantidadRechazados] CHECK ([cantidad]>(0)),
    FOREIGN KEY ([idLoteRechazado]) REFERENCES [dbo].[LotesRechazados] ([idLoteRechazado]),
    CONSTRAINT [FK__StockRech__idAlm__0C1BC9F9] FOREIGN KEY ([idAlmacen]) REFERENCES [dbo].[Almacenes] ([idAlmacen]),
    CONSTRAINT [FK__StockRech__idEst__414EAC47] FOREIGN KEY ([idEstado]) REFERENCES [dbo].[EstadosLotes] ([idEstado])
);


GO

