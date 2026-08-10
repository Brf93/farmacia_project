CREATE TABLE [dbo].[DetallesFacturasDescuentos] (
    [IdDetalleFacturaDescuento] INT             IDENTITY (1, 1) NOT NULL,
    [idFactura]                 INT             NOT NULL,
    [idProductoSKU]             INT             NOT NULL,
    [monto]                     DECIMAL (16, 2) NOT NULL,
    [idDivisa]                  INT             NOT NULL,
    [idDescuento]               INT             NOT NULL,
    CONSTRAINT [PK__Detalles__49C4A2F9CEBE008E] PRIMARY KEY CLUSTERED ([IdDetalleFacturaDescuento] ASC),
    CONSTRAINT [CK_montoDetalleFactDescuentos] CHECK ([monto]>(0)),
    CONSTRAINT [FK__DetallesF__idDes__0BE6BFCF] FOREIGN KEY ([idDescuento]) REFERENCES [dbo].[descuentos] ([idDescuento]),
    CONSTRAINT [FK__DetallesF__idDiv__0AF29B96] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__DetallesF__idFac__090A5324] FOREIGN KEY ([idFactura]) REFERENCES [dbo].[Facturas] ([idFactura]),
    CONSTRAINT [FK__DetallesF__idPro__09FE775D] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU])
);


GO

