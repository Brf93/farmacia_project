CREATE TABLE [dbo].[HistorialesOrdenesCom] (
    [idHistOC]     INT      IDENTITY (1, 1) NOT NULL,
    [idOC]         INT      NOT NULL,
    [fechActualiz] DATETIME NOT NULL,
    [idEstado]     INT      NOT NULL,
    CONSTRAINT [PK__Historia__D99CAA7CE2742113] PRIMARY KEY CLUSTERED ([idHistOC] ASC),
    CONSTRAINT [FK__Historial__idEst__3CBF0154] FOREIGN KEY ([idEstado]) REFERENCES [dbo].[EstadosOC] ([idEstado]),
    CONSTRAINT [FK__Historiale__idOC__3AD6B8E2] FOREIGN KEY ([idOC]) REFERENCES [dbo].[OrdenesDeCompra] ([idOrdenCompra])
);


GO

