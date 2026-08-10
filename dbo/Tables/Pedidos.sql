CREATE TABLE [dbo].[Pedidos] (
    [idPedido]          INT      NOT NULL,
    [idEntidadCliente]  INT      NOT NULL,
    [fechaPedido]       DATETIME NOT NULL,
    [idEntidadSucursal] INT      NOT NULL,
    [requiereEnvio]     BIT      NOT NULL,
    [idCanalDeIngreso]  INT      NOT NULL,
    CONSTRAINT [PK__Pedidos__A9F619B77C7102A6] PRIMARY KEY CLUSTERED ([idPedido] ASC),
    CONSTRAINT [FK__Pedidos__idCanal__1975C517] FOREIGN KEY ([idCanalDeIngreso]) REFERENCES [dbo].[CanalesDeIngreso] ([idCanalDeIngreso]),
    CONSTRAINT [FK__Pedidos__idEntid__51851410] FOREIGN KEY ([idEntidadCliente]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Pedidos__idEntid__52793849] FOREIGN KEY ([idEntidadSucursal]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Pedidos__idPedid__6991A7CB] FOREIGN KEY ([idPedido]) REFERENCES [dbo].[Gestiones] ([idGestion])
);


GO

