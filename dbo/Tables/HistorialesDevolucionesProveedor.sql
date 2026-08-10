CREATE TABLE [dbo].[HistorialesDevolucionesProveedor] (
    [idHistDev]          INT      IDENTITY (1, 1) NOT NULL,
    [idProductoDevuelto] INT      NOT NULL,
    [idEstado]           INT      NOT NULL,
    [fechaActualiz]      DATETIME NOT NULL,
    CONSTRAINT [PK__Historia__3111CD6A1DC2B186] PRIMARY KEY CLUSTERED ([idHistDev] ASC),
    CONSTRAINT [FK__Historial__idEst__5090EFD7] FOREIGN KEY ([idEstado]) REFERENCES [dbo].[EstadosGestiones] ([idEstadoGestion]),
    CONSTRAINT [FK__Historial__idPro__4EA8A765] FOREIGN KEY ([idProductoDevuelto]) REFERENCES [dbo].[SolicitudesDevoluciones] ([idProductoDevuelto])
);


GO

