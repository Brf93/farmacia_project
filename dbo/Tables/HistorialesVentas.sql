CREATE TABLE [dbo].[HistorialesVentas] (
    [idHistVenta]    INT           IDENTITY (1, 1) NOT NULL,
    [idVenta]        INT           NOT NULL,
    [obeservaciones] VARCHAR (200) NOT NULL,
    [fechaActualiz]  DATETIME      NOT NULL,
    [idEstadoVenta]  INT           NOT NULL,
    CONSTRAINT [PK__Historia__A415D1269A9EF7EF] PRIMARY KEY CLUSTERED ([idHistVenta] ASC),
    CONSTRAINT [FK__Historial__idEst__70FDBF69] FOREIGN KEY ([idEstadoVenta]) REFERENCES [dbo].[EstadosVentas] ([idEstadoVenta]),
    CONSTRAINT [FK__Historial__idVen__3F9B6DFF] FOREIGN KEY ([idVenta]) REFERENCES [dbo].[Ventas] ([IdVenta])
);


GO

