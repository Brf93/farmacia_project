CREATE TABLE [dbo].[HistorialesReembolsos] (
    [idHistorialReembolso] INT      IDENTITY (1, 1) NOT NULL,
    [idReembolso]          INT      NOT NULL,
    [fechaActualiz]        DATETIME NOT NULL,
    [idEstadoGestion]      INT      NOT NULL,
    CONSTRAINT [PK__Historia__4B730D83A8B62F0E] PRIMARY KEY CLUSTERED ([idHistorialReembolso] ASC),
    CONSTRAINT [FK__Historial__idEst__4A18FC72] FOREIGN KEY ([idEstadoGestion]) REFERENCES [dbo].[EstadosGestiones] ([idEstadoGestion]),
    CONSTRAINT [FK__Historial__idRee__4924D839] FOREIGN KEY ([idReembolso]) REFERENCES [dbo].[ReembolsosSolicitados] ([idReembolso])
);


GO

