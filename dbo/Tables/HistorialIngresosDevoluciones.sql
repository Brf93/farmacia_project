CREATE TABLE [dbo].[HistorialIngresosDevoluciones] (
    [IdHistoriaIngresolDev] INT           IDENTITY (1, 1) NOT NULL,
    [IdIngresoDevolucion]   INT           NOT NULL,
    [observ]                VARCHAR (200) NOT NULL,
    [fechaActualiz]         DATETIME      NOT NULL,
    [idEstadoIngresoDevol]  INT           NOT NULL,
    CONSTRAINT [PK__Historia__8E8F3063CB2DFF77] PRIMARY KEY CLUSTERED ([IdHistoriaIngresolDev] ASC),
    CONSTRAINT [FK__Historial__idEst__5D2BD0E6] FOREIGN KEY ([idEstadoIngresoDevol]) REFERENCES [dbo].[EstadosGestiones] ([idEstadoGestion]),
    CONSTRAINT [FK__Historial__IdIng__5C37ACAD] FOREIGN KEY ([IdIngresoDevolucion]) REFERENCES [dbo].[IngresosDevoluciones] ([IdIngresoDevolucion])
);


GO

