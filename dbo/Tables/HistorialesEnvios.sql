CREATE TABLE [dbo].[HistorialesEnvios] (
    [idHistorialEnvio] INT      IDENTITY (1, 1) NOT NULL,
    [idEnvio]          INT      NOT NULL,
    [fechaActualiz]    DATETIME NOT NULL,
    [idEstadoEnvio]    INT      NOT NULL,
    CONSTRAINT [PK__Historia__DC1717B8D33E70F0] PRIMARY KEY CLUSTERED ([idHistorialEnvio] ASC),
    CONSTRAINT [FK__Historial__idEnv__370627FE] FOREIGN KEY ([idEnvio]) REFERENCES [dbo].[Envios] ([idEnvio]),
    CONSTRAINT [FK__Historial__idEst__361203C5] FOREIGN KEY ([idEstadoEnvio]) REFERENCES [dbo].[EstadosEnvios] ([idEstadoEnvio])
);


GO

