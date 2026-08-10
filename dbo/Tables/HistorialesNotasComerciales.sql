CREATE TABLE [dbo].[HistorialesNotasComerciales] (
    [idHistorialesNC] INT      IDENTITY (1, 1) NOT NULL,
    [idNota]          INT      NOT NULL,
    [FechaActualiz]   DATETIME NOT NULL,
    [idEstadoNota]    INT      NOT NULL,
    CONSTRAINT [PK__Historia__9D3215B781281FAA] PRIMARY KEY CLUSTERED ([idHistorialesNC] ASC),
    CONSTRAINT [FK__Historial__idEst__62AFA012] FOREIGN KEY ([idEstadoNota]) REFERENCES [dbo].[estadosNota] ([idEstadoNota]),
    CONSTRAINT [FK__Historial__idNot__63A3C44B] FOREIGN KEY ([idNota]) REFERENCES [dbo].[NotasComerciales] ([idNota])
);


GO

