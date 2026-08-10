CREATE TABLE [dbo].[DetallesFacturasImpuestos] (
    [idDetalleImpuesto] INT            IDENTITY (1, 1) NOT NULL,
    [idDetalleFactura]  INT            NOT NULL,
    [idTipoImpuesto]    INT            NOT NULL,
    -- DECIMAL (4,2): rango exacto 0.00 a 99.99. Cubre todas las alicuotas reales
    -- (IVA 0 / 10.5 / 21 / 27, IIBB, internos) y coincide con el CHECK, que ahora usa
    -- < 100 en vez de <= 100: con DECIMAL(4,2) el valor 100 no entra y daba
    -- "arithmetic overflow" en vez de un error de constraint claro.
    [alicuota]          DECIMAL (4, 2) NOT NULL,
    CONSTRAINT [PK__Detalles__D61BC88E7EA59EFF] PRIMARY KEY CLUSTERED ([idDetalleImpuesto] ASC),
    CONSTRAINT [CK_alicuotaFactImpuestos] CHECK ([alicuota]>=(0) AND [alicuota]<(100)),
    CONSTRAINT [FK__DetallesF__idDet__0DCF0841] FOREIGN KEY ([idDetalleFactura]) REFERENCES [dbo].[DetallesFacturas] ([idDetalleFactura]),
    CONSTRAINT [FK__DetallesF__idTip__10AB74EC] FOREIGN KEY ([idTipoImpuesto]) REFERENCES [dbo].[TiposDeImpuestos] ([idTipoImpuesto])
);


GO

