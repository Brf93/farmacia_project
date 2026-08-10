CREATE TABLE [dbo].[detallesReporteAfiliados] (
    [idDetRepotAfiliado] INT             NOT NULL,
    [idProductoSKU]      INT             NOT NULL,
    [observacion]        VARCHAR (400)   NULL,
    [idAfiliado]         INT             NOT NULL,
    [idReporteAfiliado]  INT             NOT NULL,
    [cantidadProdSKU]    INT             NULL,
    [idDescuento]        INT             NOT NULL,
    [montoReintegro]     DECIMAL (18, 2) NULL,
    [idReceta]           INT             NOT NULL,
    [idVenta]            INT             NOT NULL,
    [idDivisa]           INT             NOT NULL,
    PRIMARY KEY CLUSTERED ([idDetRepotAfiliado] ASC),
    CONSTRAINT [ck_detalleReporteAfiliado] CHECK ([cantidadProdSKU]>(0)),
    CONSTRAINT [FK__detallesR__idAfi__278EDA44] FOREIGN KEY ([idAfiliado]) REFERENCES [dbo].[Afiliados] ([idAfiliado]),
    CONSTRAINT [FK__detallesR__idDes__297722B6] FOREIGN KEY ([idDescuento]) REFERENCES [dbo].[descuentos] ([idDescuento]),
    CONSTRAINT [FK__detallesR__idDiv__2A6B46EF] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__detallesR__idPro__2882FE7D] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__detallesR__idRec__2B5F6B28] FOREIGN KEY ([idReceta]) REFERENCES [dbo].[RecetasMedicas] ([idReceta]),
    CONSTRAINT [FK__detallesR__idRep__269AB60B] FOREIGN KEY ([idReporteAfiliado]) REFERENCES [dbo].[ReportesAfiliados] ([idReporteAfiliado]),
    CONSTRAINT [FK__detallesR__idVen__2C538F61] FOREIGN KEY ([idVenta]) REFERENCES [dbo].[Ventas] ([IdVenta])
);


GO

