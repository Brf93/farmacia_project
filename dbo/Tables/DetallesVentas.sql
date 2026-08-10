CREATE TABLE [dbo].[DetallesVentas] (
    [IdDetalleVenta]        INT             IDENTITY (1, 1) NOT NULL,
    [idVenta]               INT             NOT NULL,
    [idProductoSKU]         INT             NOT NULL,
    [cantidad]              INT             NOT NULL,
    [idDetalleListaPublico] INT             NOT NULL,
    [idMetodoPago]          INT             NOT NULL,
    [montoPago]             DECIMAL (18, 2) NOT NULL,
    [observacion]           VARCHAR (400)   NULL,
    [idDivisa]              INT             NOT NULL,
    CONSTRAINT [PK__Detalles__AAA5CEC2547D6387] PRIMARY KEY CLUSTERED ([IdDetalleVenta] ASC),
    CONSTRAINT [ck_detVentCantidad] CHECK ([cantidad]>(0)),
    CONSTRAINT [ck_detVentMonto] CHECK ([montoPago]>(0)),
    CONSTRAINT [FK__DetallesV__idDet__7F80E8EA] FOREIGN KEY ([idDetalleListaPublico]) REFERENCES [dbo].[detallesListaPublico] ([idDetalleListaPublico]),
    CONSTRAINT [FK__DetallesV__idDiv__0169315C] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__DetallesV__idMet__00750D23] FOREIGN KEY ([idMetodoPago]) REFERENCES [dbo].[MetodosDePago] ([idMetodoPago]),
    CONSTRAINT [FK__DetallesV__idPro__7E8CC4B1] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__DetallesV__idVen__7D98A078] FOREIGN KEY ([idVenta]) REFERENCES [dbo].[Ventas] ([IdVenta])
);


GO

