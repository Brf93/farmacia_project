CREATE TABLE [dbo].[DetallesFacturasImpuestos] (
    [idDetalleImpuesto] INT            IDENTITY (1, 1) NOT NULL,
    [idDetalleFactura]  INT            NOT NULL,
    [idTipoImpuesto]    INT            NOT NULL,
    [alicuota]          DECIMAL (5, 2) NOT NULL,
    CONSTRAINT [PK__Detalles__D61BC88E7EA59EFF] PRIMARY KEY CLUSTERED ([idDetalleImpuesto] ASC),
    CONSTRAINT [CK_alicuotaFactImpuestos] CHECK ([alicuota]>=(0) AND [alicuota]<=(100)),
    CONSTRAINT [FK__DetallesF__idDet__0DCF0841] FOREIGN KEY ([idDetalleFactura]) REFERENCES [dbo].[DetallesFacturas] ([idDetalleFactura]),
    CONSTRAINT [FK__DetallesF__idTip__10AB74EC] FOREIGN KEY ([idTipoImpuesto]) REFERENCES [dbo].[TiposDeImpuestos] ([idTipoImpuesto])
);


GO

