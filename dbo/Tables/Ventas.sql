CREATE TABLE [dbo].[Ventas] (
    [IdVenta]           INT      IDENTITY (1, 1) NOT NULL,
    [idGestion]         INT      NOT NULL,
    [idFactura]         INT      NOT NULL,
    [fechaVenta]        DATETIME NOT NULL,
    [idEntidadEmpleado] INT      NOT NULL,
    CONSTRAINT [PK__Ventas__BC1240BD4479B5FC] PRIMARY KEY CLUSTERED ([IdVenta] ASC),
    CONSTRAINT [FK__Ventas__idEntida__7BB05806] FOREIGN KEY ([idEntidadEmpleado]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Ventas__idFactur__7ABC33CD] FOREIGN KEY ([idFactura]) REFERENCES [dbo].[Facturas] ([idFactura]),
    CONSTRAINT [FK__Ventas__idGestio__79C80F94] FOREIGN KEY ([idGestion]) REFERENCES [dbo].[Pedidos] ([idPedido])
);


GO

