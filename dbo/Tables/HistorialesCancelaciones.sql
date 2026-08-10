CREATE TABLE [dbo].[HistorialesCancelaciones] (
    [idHistorialCancelacion] INT      IDENTITY (1, 1) NOT NULL,
    [idCancelacion]          INT      NOT NULL,
    [fechaActualiz]          DATETIME NOT NULL,
    [idEstadoGestion]        INT      NOT NULL,
    CONSTRAINT [PK__Historia__7583027A853BAF09] PRIMARY KEY CLUSTERED ([idHistorialCancelacion] ASC),
    CONSTRAINT [FK__Historial__idCan__39E294A9] FOREIGN KEY ([idCancelacion]) REFERENCES [dbo].[Cancelaciones] ([idCancelacion]),
    CONSTRAINT [FK__Historial__idEst__37FA4C37] FOREIGN KEY ([idEstadoGestion]) REFERENCES [dbo].[EstadosGestiones] ([idEstadoGestion])
);


GO

