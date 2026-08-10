CREATE TABLE [dbo].[DetallesVentasImpuestos] (
    [idDetalleImpuesto] INT            IDENTITY (1, 1) NOT NULL,
    [idDetalleVenta]    INT            NOT NULL,
    [idTipoImpuesto]    INT            NOT NULL,
    [alicuota]          DECIMAL (5, 2) NOT NULL,
    CONSTRAINT [PK__Detalles__D61BC88E5588745D] PRIMARY KEY CLUSTERED ([idDetalleImpuesto] ASC),
    CONSTRAINT [ck_detVentImpAli] CHECK ([alicuota]>=(1) AND [alicuota]<=(100)),
    CONSTRAINT [FK__DetallesV__idDet__035179CE] FOREIGN KEY ([idDetalleVenta]) REFERENCES [dbo].[DetallesVentas] ([IdDetalleVenta]),
    CONSTRAINT [FK__DetallesV__idTip__04459E07] FOREIGN KEY ([idTipoImpuesto]) REFERENCES [dbo].[TiposDeImpuestos] ([idTipoImpuesto])
);


GO

