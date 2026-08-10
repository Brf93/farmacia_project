CREATE TABLE [dbo].[DetallesFacturas] (
    [idDetalleFactura]     INT             IDENTITY (1, 1) NOT NULL,
    [idFactura]            INT             NOT NULL,
    [idDetalleListaPrecio] INT             NOT NULL,
    [cantidad]             INT             NOT NULL,
    [idMetodoPago]         INT             NOT NULL,
    [montoPago]            DECIMAL (18, 2) NOT NULL,
    [idDivisa]             INT             NOT NULL,
    [observ]               VARCHAR (400)   NOT NULL,
    CONSTRAINT [PK__Detalles__DFF38252BFC6A346] PRIMARY KEY CLUSTERED ([idDetalleFactura] ASC),
    CONSTRAINT [CK_cantidadDetFact] CHECK ([cantidad]>(0)),
    CONSTRAINT [CK_DetalleFactura_Cant_Pos] CHECK ([cantidad]>(0)),
    CONSTRAINT [CK_MontoDetalleFact] CHECK ([montoPago]>(0)),
    CONSTRAINT [FK__DetallesF__idDet__0FB750B3] FOREIGN KEY ([idDetalleListaPrecio]) REFERENCES [dbo].[detallesListaPublico] ([idDetalleListaPublico]),
    CONSTRAINT [FK__DetallesF__idDiv__1293BD5E] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__DetallesF__idFac__0CDAE408] FOREIGN KEY ([idFactura]) REFERENCES [dbo].[Facturas] ([idFactura]),
    CONSTRAINT [FK__DetallesF__idMet__0EC32C7A] FOREIGN KEY ([idMetodoPago]) REFERENCES [dbo].[MetodosDePago] ([idMetodoPago])
);


GO

