CREATE TABLE [dbo].[MedicamentosPrincActivo] (
    [idProductoBase]    INT             NOT NULL,
    [idPrincipioActivo] INT             NOT NULL,
    [fuerzaCantidad]    DECIMAL (10, 2) NULL,
    [idUnidadFuerza]    INT             NOT NULL,
    [densidadCantidad]  DECIMAL (10, 2) NULL,
    [idUnidadDensidad]  INT             NOT NULL,
    PRIMARY KEY CLUSTERED ([idProductoBase] ASC),
    CONSTRAINT [ck_DensidadCantPositiva] CHECK ([densidadCantidad]>=(0)),
    CONSTRAINT [CK_FuerzaCantidadPositiva] CHECK ([fuerzaCantidad]>(0)),
    CONSTRAINT [FK__Medicamen__idPri__1E3A7A34] FOREIGN KEY ([idPrincipioActivo]) REFERENCES [dbo].[PrincipiosActivos] ([idPrincipioActivo]),
    CONSTRAINT [FK__Medicamen__idPro__1D4655FB] FOREIGN KEY ([idProductoBase]) REFERENCES [dbo].[ProductosBase] ([idProductoBase]),
    CONSTRAINT [FK__Medicamen__idUni__1F2E9E6D] FOREIGN KEY ([idUnidadFuerza]) REFERENCES [dbo].[UnidadesMedidaFuerza] ([idUnidadFuerza]),
    CONSTRAINT [FK__Medicamen__idUni__2022C2A6] FOREIGN KEY ([idUnidadDensidad]) REFERENCES [dbo].[UnidadesDensidad] ([idUnidadDensidad])
);


GO

