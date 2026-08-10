CREATE TABLE [dbo].[DetallesOc] (
    [idDetOC]                 INT           IDENTITY (1, 1) NOT NULL,
    [idOrdenCompra]           INT           NOT NULL,
    [idProductoSKU]           INT           NOT NULL,
    [idDetalleListaProveedor] INT           NOT NULL,
    [cantidad]                INT           NOT NULL,
    [idCondicion]             INT           NOT NULL,
    [observacion]             VARCHAR (400) NULL,
    CONSTRAINT [PK__Detalles__85E5DB56ABE3FB2B] PRIMARY KEY CLUSTERED ([idDetOC] ASC),
    CONSTRAINT [CK_cantidadDetalleOC] CHECK ([cantidad]>(0)),
    CONSTRAINT [FK__DetallesO__idCon__1940BAED] FOREIGN KEY ([idCondicion]) REFERENCES [dbo].[CondicionesComerciales] ([idCondicion]),
    CONSTRAINT [FK__DetallesO__idOrd__1758727B] FOREIGN KEY ([idOrdenCompra]) REFERENCES [dbo].[OrdenesDeCompra] ([idOrdenCompra]),
    CONSTRAINT [FK__DetallesO__idPro__184C96B4] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [fk_idDetalleListaProv] FOREIGN KEY ([idDetalleListaProveedor]) REFERENCES [dbo].[detallesListaProveedor] ([idDetalleListaProveedor])
);


GO

