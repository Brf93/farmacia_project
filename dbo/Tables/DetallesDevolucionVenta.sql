CREATE TABLE [dbo].[DetallesDevolucionVenta] (
    [idDetalleDevolucion]   INT           IDENTITY (1, 1) NOT NULL,
    [idDevolucion]          INT           NOT NULL,
    [idProductoSKU]         INT           NOT NULL,
    [idDetalleListaPublico] INT           NOT NULL,
    [cantidadProductoSKU]   INT           NOT NULL,
    [observaciones]         VARCHAR (400) NOT NULL,
    CONSTRAINT [PK__Detalles__1AE5574E8B9B6820] PRIMARY KEY CLUSTERED ([idDetalleDevolucion] ASC),
    CONSTRAINT [CK_cantidadProductoSKUVenta] CHECK ([cantidadProductoSKU]>(0)),
    CONSTRAINT [FK__DetallesD__idDet__740F363E] FOREIGN KEY ([idDetalleListaPublico]) REFERENCES [dbo].[detallesListaPublico] ([idDetalleListaPublico]),
    CONSTRAINT [FK__DetallesD__idDev__7226EDCC] FOREIGN KEY ([idDevolucion]) REFERENCES [dbo].[DevolucionesSolicitadas] ([idDevolucion]),
    CONSTRAINT [FK__DetallesD__idPro__731B1205] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU])
);


GO

