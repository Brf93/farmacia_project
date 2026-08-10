CREATE TABLE [dbo].[DetallesVentasOOSS] (
    [IdDetalleVentaOOSS]   INT           IDENTITY (1, 1) NOT NULL,
    [idVentaOOSS]          INT           NOT NULL,
    [idProductoObraSocial] INT           NOT NULL,
    [cantidad]             INT           NOT NULL,
    [observ]               VARCHAR (400) NULL,
    CONSTRAINT [PK__Detalles__1FF83A9A1826E36B] PRIMARY KEY CLUSTERED ([IdDetalleVentaOOSS] ASC),
    CONSTRAINT [ck_detVentOOSSCant] CHECK ([cantidad]>(0)),
    CONSTRAINT [FK__DetallesV__idPro__74CE504D] FOREIGN KEY ([idProductoObraSocial]) REFERENCES [dbo].[ListaPreciosDescuento] ([idListaPreciosDescuento]),
    CONSTRAINT [FK__DetallesV__idPro__75C27486] FOREIGN KEY ([idProductoObraSocial]) REFERENCES [dbo].[DetallesPreciosProdOOSS] ([idProductoObraSocial]),
    CONSTRAINT [FK__DetallesV__idVen__76B698BF] FOREIGN KEY ([idVentaOOSS]) REFERENCES [dbo].[VentasOOSS] ([IdVentaOSS])
);


GO

