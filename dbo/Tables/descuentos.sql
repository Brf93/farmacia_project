CREATE TABLE [dbo].[descuentos] (
    [idDescuento]         INT            NOT NULL,
    [idTipoDescuento]     INT            NOT NULL,
    [procentaje]          DECIMAL (5, 2) NOT NULL,
    [estado]              BIT            NOT NULL,
    [fechaInicioVigencia] DATETIME       NOT NULL,
    [fechaFinVigencia]    DATETIME       NOT NULL,
    CONSTRAINT [PK__descuent__33F69846314666A9] PRIMARY KEY CLUSTERED ([idDescuento] ASC),
    CONSTRAINT [CK_Descuentos_Porcentaje] CHECK ([procentaje]>=(0) AND [procentaje]<=(100)),
    CONSTRAINT [CK_DescuentosFecha] CHECK ([fechaInicioVigencia]<[fechaFinVigencia]),
    CONSTRAINT [FK__descuento__idTip__119F9925] FOREIGN KEY ([idTipoDescuento]) REFERENCES [dbo].[tiposDescuentos] ([idTipoDescuento])
);


GO

