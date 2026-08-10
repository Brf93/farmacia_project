CREATE TABLE [dbo].[detallesReporteFacturacion] (
    [idDetRepotFactura] INT             NOT NULL,
    [idReporteFactura]  INT             NOT NULL,
    [idFactura]         INT             NOT NULL,
    [idProductoSKU]     INT             NOT NULL,
    [precioVentaNeto]   DECIMAL (18, 2) NULL,
    [observacion]       VARCHAR (400)   NULL,
    [cantidadProdSKU]   INT             NULL,
    [idDivisa]          INT             NOT NULL,
    PRIMARY KEY CLUSTERED ([idDetRepotFactura] ASC),
    CONSTRAINT [ck_detReportFacCantidad] CHECK ([cantidadProdSKU]>(0)),
    CONSTRAINT [ck_detReportFacPrecio] CHECK ([precioVentaNeto]>(0)),
    CONSTRAINT [FK__detallesR__idDiv__25A691D2] FOREIGN KEY ([idDivisa]) REFERENCES [dbo].[Divisas] ([idDivisa]),
    CONSTRAINT [FK__detallesR__idFac__23BE4960] FOREIGN KEY ([idFactura]) REFERENCES [dbo].[Facturas] ([idFactura]),
    CONSTRAINT [FK__detallesR__idPro__24B26D99] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__detallesR__idRep__22CA2527] FOREIGN KEY ([idReporteFactura]) REFERENCES [dbo].[ReportesFacturacion] ([idReporteFactura])
);


GO

