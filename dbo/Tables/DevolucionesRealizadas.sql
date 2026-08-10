CREATE TABLE [dbo].[DevolucionesRealizadas] (
    [idDevolucionRealizada] INT      NOT NULL,
    [idDevolucion]          INT      NOT NULL,
    [idEntidadCliente]      INT      NOT NULL,
    [fechaDevolucion]       DATETIME NULL,
    [idNotaCredito]         INT      NOT NULL,
    PRIMARY KEY CLUSTERED ([idDevolucionRealizada] ASC),
    FOREIGN KEY ([idDevolucion]) REFERENCES [dbo].[DevolucionesSolicitadas] ([idDevolucion]),
    FOREIGN KEY ([idNotaCredito]) REFERENCES [dbo].[NotasComerciales] ([idNota]),
    CONSTRAINT [FK__Devolucio__idEnt__6E565CE8] FOREIGN KEY ([idEntidadCliente]) REFERENCES [dbo].[Entidades] ([idEntidad])
);


GO

