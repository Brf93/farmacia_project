CREATE TABLE [dbo].[StocksLote] (
    [idStockLote]        INT IDENTITY (1, 1) NOT NULL,
    [idLote]             INT NOT NULL,
    [idAlmacen]          INT NOT NULL,
    [cantidadDisponible] INT NOT NULL,
    [cantidadEnEspera]   INT NOT NULL,
    [idEstado]           INT NOT NULL,
    CONSTRAINT [PK__StocksLo__4C9ED0521A158F19] PRIMARY KEY CLUSTERED ([idStockLote] ASC),
    CONSTRAINT [CK_cantidadDispLote] CHECK ([cantidadDisponible]>(0)),
    CONSTRAINT [CK_cantidadEnEspera] CHECK ([cantidadEnEspera]>(0)),
    CONSTRAINT [FK__StocksLot__idAlm__0B27A5C0] FOREIGN KEY ([idAlmacen]) REFERENCES [dbo].[Almacenes] ([idAlmacen]),
    CONSTRAINT [FK__StocksLot__idEst__3F6663D5] FOREIGN KEY ([idEstado]) REFERENCES [dbo].[EstadosLotes] ([idEstado]),
    CONSTRAINT [FK__StocksLot__idLot__3E723F9C] FOREIGN KEY ([idLote]) REFERENCES [dbo].[Lotes] ([idLote])
);


GO

