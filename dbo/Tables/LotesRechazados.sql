CREATE TABLE [dbo].[LotesRechazados] (
    [idLoteRechazado]        INT          NOT NULL,
    [idProductoSKU]          INT          NOT NULL,
    [nroLote]                VARCHAR (50) NULL,
    [fechaFabricacion]       DATETIME     NULL,
    [fechaVencimiento]       DATETIME     NULL,
    [fechaIngreso]           DATETIME     NULL,
    [cantidadInicialProdSKU] INT          NULL,
    [idUnidadDeMedida]       INT          NOT NULL,
    [idRemito]               INT          NOT NULL,
    PRIMARY KEY CLUSTERED ([idLoteRechazado] ASC),
    CONSTRAINT [CK_CantidadInicialLoteRechazado] CHECK ([cantidadInicialProdSKU]>(0)),
    CONSTRAINT [CK_LotesRechFechas] CHECK ([fechaVencimiento]>[fechaFabricacion]),
    CONSTRAINT [FK__LotesRech__idPro__3D7E1B63] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__LotesRech__idRem__3C89F72A] FOREIGN KEY ([idRemito]) REFERENCES [dbo].[remitos] ([idRemito]),
    CONSTRAINT [FK__LotesRech__idUni__3B95D2F1] FOREIGN KEY ([idUnidadDeMedida]) REFERENCES [dbo].[UnidadesDeMedida] ([idUnidadDeMedida])
);


GO

