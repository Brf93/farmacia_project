CREATE TABLE [dbo].[HistorialesDevolucionesCliente] (
    [idHistorialDevolucion] INT      IDENTITY (1, 1) NOT NULL,
    [idGestion]             INT      NOT NULL,
    [fechaActualiz]         DATETIME NOT NULL,
    [idEstadoGestion]       INT      NOT NULL,
    CONSTRAINT [PK__Historia__8ED87C5A235A74F8] PRIMARY KEY CLUSTERED ([idHistorialDevolucion] ASC),
    CONSTRAINT [FK__Historial__idEst__38EE7070] FOREIGN KEY ([idEstadoGestion]) REFERENCES [dbo].[EstadosGestiones] ([idEstadoGestion]),
    CONSTRAINT [FK__Historial__idGes__50C5FA01] FOREIGN KEY ([idGestion]) REFERENCES [dbo].[Gestiones] ([idGestion])
);


GO

