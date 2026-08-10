CREATE TABLE [dbo].[DevolucionesSolicitadas] (
    [idDevolucion]       INT      NOT NULL,
    [idVenta]            INT      NOT NULL,
    [fechaSolicitud]     DATETIME NULL,
    [idMotivoDevolucion] INT      NOT NULL,
    PRIMARY KEY CLUSTERED ([idDevolucion] ASC),
    FOREIGN KEY ([idMotivoDevolucion]) REFERENCES [dbo].[MotivosDevolucionesCliente] ([idMotivoDev]),
    CONSTRAINT [FK__Devolucio__idDev__4FD1D5C8] FOREIGN KEY ([idDevolucion]) REFERENCES [dbo].[Gestiones] ([idGestion]),
    CONSTRAINT [FK__Devolucio__idVen__6A85CC04] FOREIGN KEY ([idVenta]) REFERENCES [dbo].[Ventas] ([IdVenta])
);


GO

