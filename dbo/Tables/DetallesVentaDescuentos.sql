CREATE TABLE [dbo].[DetallesVentaDescuentos] (
    [IdDetalleVentaDescuento] INT IDENTITY (1, 1) NOT NULL,
    [idFactura]               INT NOT NULL,
    [idProductoSKU]           INT NOT NULL,
    [cantidad]                INT NOT NULL,
    [idDivisa]                INT NOT NULL,
    [idDescuento]             INT NOT NULL,
    CONSTRAINT [PK__Detalles__7694AE71693B34F2] PRIMARY KEY CLUSTERED ([IdDetalleVentaDescuento] ASC),
    CONSTRAINT [ck_detVentDescCantidad] CHECK ([cantidad]>(0)),
    CONSTRAINT [FK__DetallesV__idDes__1E05700A] FOREIGN KEY ([idDescuento]) REFERENCES [dbo].[descuentos] ([idDescuento]),
    CONSTRAINT [FK__DetallesV__idDiv__20E1DCB5] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__DetallesV__idFac__1EF99443] FOREIGN KEY ([idFactura]) REFERENCES [dbo].[Facturas] ([idFactura]),
    CONSTRAINT [FK__DetallesV__idPro__1FEDB87C] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU])
);


GO

