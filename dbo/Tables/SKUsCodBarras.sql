CREATE TABLE [dbo].[SKUsCodBarras] (
    [idCodBarra]     INT          IDENTITY (1, 1) NOT NULL,
    [idProductoSKU]  INT          NOT NULL,
    [idTipoCodBarra] INT          NOT NULL,
    [codigo]         VARCHAR (50) NOT NULL,
    [idTipoEmpaque]  INT          NOT NULL,
    [esPrimario]     BIT          NOT NULL,
    CONSTRAINT [PK__SKUsCodB__64B9089B7C216913] PRIMARY KEY CLUSTERED ([idCodBarra] ASC),
    CONSTRAINT [FK__SKUsCodBa__idPro__5DEAEAF5] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__SKUsCodBa__idTip__5C02A283] FOREIGN KEY ([idTipoEmpaque]) REFERENCES [dbo].[EmpaquesSKUCod] ([idTipoEmpaque]),
    CONSTRAINT [FK__SKUsCodBa__idTip__5CF6C6BC] FOREIGN KEY ([idTipoCodBarra]) REFERENCES [dbo].[TiposCodigosBarras] ([idTipoCodBarra])
);


GO

