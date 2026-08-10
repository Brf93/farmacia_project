CREATE TABLE [dbo].[Ventas] (
    [IdVenta]           INT      IDENTITY (1, 1) NOT NULL,
    [idGestion]         INT      NULL,
    [idFactura]         INT      NOT NULL,
    [fechaVenta]        DATETIME NOT NULL,
    [idEntidadEmpleado] INT      NOT NULL,
    CONSTRAINT [PK__Ventas__BC1240BD4479B5FC] PRIMARY KEY CLUSTERED ([IdVenta] ASC),
    CONSTRAINT [FK__Ventas__idEntida__7BB05806] FOREIGN KEY ([idEntidadEmpleado]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Ventas__idFactur__7ABC33CD] FOREIGN KEY ([idFactura]) REFERENCES [dbo].[Facturas] ([idFactura]),
    -- idGestion apunta al supertipo Gestiones (antes apuntaba a Pedidos.idPedido, pese al nombre).
    -- Pedidos es subtipo de Gestiones con PK compartida, asi que todo idPedido preexistente
    -- sigue siendo un idGestion valido: el cambio es un ensanchamiento, no rompe datos.
    -- Nullable para permitir la venta de mostrador, que no nace de un pedido.
    CONSTRAINT [FK_Ventas_Gestiones] FOREIGN KEY ([idGestion]) REFERENCES [dbo].[Gestiones] ([idGestion])
);


GO

