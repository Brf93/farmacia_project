CREATE TABLE [dbo].[HistorialesPedidos] (
    [idHistPedido]   INT           IDENTITY (1, 1) NOT NULL,
    [idPedido]       INT           NOT NULL,
    [fechaActualiz]  DATETIME      NOT NULL,
    [idEstadoPedido] INT           NOT NULL,
    [observaciones]  VARCHAR (400) NULL,
    CONSTRAINT [PK__Historia__86504C62A0AD644D] PRIMARY KEY CLUSTERED ([idHistPedido] ASC),
    CONSTRAINT [FK__Historial__idEst__3EA749C6] FOREIGN KEY ([idEstadoPedido]) REFERENCES [dbo].[EstadosPedidos] ([idEstadoPedido]),
    CONSTRAINT [FK__Historial__idPed__3DB3258D] FOREIGN KEY ([idPedido]) REFERENCES [dbo].[Pedidos] ([idPedido])
);


GO

