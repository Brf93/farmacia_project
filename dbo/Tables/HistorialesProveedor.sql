CREATE TABLE [dbo].[HistorialesProveedor] (
    [idHistorialProveedor] INT IDENTITY (1, 1) NOT NULL,
    [idHistorialStock]     INT NOT NULL,
    [idEntidadProveedor]   INT NOT NULL,
    [idRemito]             INT NOT NULL,
    CONSTRAINT [PK__Historia__BE47F8EF5FDF8F5E] PRIMARY KEY CLUSTERED ([idHistorialProveedor] ASC),
    CONSTRAINT [FK__Historial__idEnt__4460231C] FOREIGN KEY ([idEntidadProveedor]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Historial__idHis__408F9238] FOREIGN KEY ([idHistorialStock]) REFERENCES [dbo].[HistorialesStock] ([idHistorialStock]),
    CONSTRAINT [FK__Historial__idRem__45544755] FOREIGN KEY ([idRemito]) REFERENCES [dbo].[remitos] ([idRemito])
);


GO

