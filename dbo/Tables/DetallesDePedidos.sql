CREATE TABLE [dbo].[DetallesDePedidos] (
    [idDetallePedido]       INT             IDENTITY (1, 1) NOT NULL,
    [idPedido]              INT             NOT NULL,
    [idProductoSKU]         INT             NOT NULL,
    [cantidad]              INT             NOT NULL,
    [idDetalleListaPublico] INT             NOT NULL,
    [idMetodoPago]          INT             NOT NULL,
    [montoPago]             DECIMAL (18, 2) NOT NULL,
    [observ]                VARCHAR (400)   NOT NULL,
    [idDivisa]              INT             NOT NULL,
    CONSTRAINT [PK__Detalles__610F00561DAEEDE6] PRIMARY KEY CLUSTERED ([idDetallePedido] ASC),
    CONSTRAINT [CK_cantidadDetPedido] CHECK ([cantidad]>(0)),
    CONSTRAINT [CK_MontoDetPedidos] CHECK ([montoPago]>(0)),
    CONSTRAINT [FK__DetallesD__idDet__78D3EB5B] FOREIGN KEY ([idDetalleListaPublico]) REFERENCES [dbo].[detallesListaPublico] ([idDetalleListaPublico]),
    CONSTRAINT [FK__DetallesD__idDiv__75035A77] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__DetallesD__idMet__75F77EB0] FOREIGN KEY ([idMetodoPago]) REFERENCES [dbo].[MetodosDePago] ([idMetodoPago]),
    CONSTRAINT [FK__DetallesD__idPed__76EBA2E9] FOREIGN KEY ([idPedido]) REFERENCES [dbo].[Pedidos] ([idPedido]),
    CONSTRAINT [FK__DetallesD__idPro__77DFC722] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU])
);


GO

