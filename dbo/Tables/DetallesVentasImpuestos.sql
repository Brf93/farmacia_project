CREATE TABLE [dbo].[DetallesVentasImpuestos] (
    [idDetalleImpuesto] INT            IDENTITY (1, 1) NOT NULL,
    [idDetalleVenta]    INT            NOT NULL,
    [idTipoImpuesto]    INT            NOT NULL,
    -- DECIMAL (4,2): rango exacto 0.00 a 99.99, alineado con el CHECK.
    -- El limite inferior era >= 1, lo que rechazaba la alicuota 0 y dejaba afuera
    -- a los productos exentos de IVA (habitual en medicamentos).
    [alicuota]          DECIMAL (4, 2) NOT NULL,
    CONSTRAINT [PK__Detalles__D61BC88E5588745D] PRIMARY KEY CLUSTERED ([idDetalleImpuesto] ASC),
    CONSTRAINT [ck_detVentImpAli] CHECK ([alicuota]>=(0) AND [alicuota]<(100)),
    CONSTRAINT [FK__DetallesV__idDet__035179CE] FOREIGN KEY ([idDetalleVenta]) REFERENCES [dbo].[DetallesVentas] ([IdDetalleVenta]),
    CONSTRAINT [FK__DetallesV__idTip__04459E07] FOREIGN KEY ([idTipoImpuesto]) REFERENCES [dbo].[TiposDeImpuestos] ([idTipoImpuesto])
);


GO

