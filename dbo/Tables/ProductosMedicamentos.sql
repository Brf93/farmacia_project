CREATE TABLE [dbo].[ProductosMedicamentos] (
    [idProductoBase]  INT NOT NULL,
    [idFormaGalenica] INT NOT NULL,
    [idViaAdm]        INT NOT NULL,
    [idTipoVentaMed]  INT NOT NULL,
    [requiereFrio]    BIT NULL,
    PRIMARY KEY CLUSTERED ([idProductoBase] ASC),
    CONSTRAINT [FK__Productos__idFor__2116E6DF] FOREIGN KEY ([idFormaGalenica]) REFERENCES [dbo].[FormasGalenicas] ([idFormaGalenica]),
    CONSTRAINT [FK__Productos__idPro__7814D14C] FOREIGN KEY ([idProductoBase]) REFERENCES [dbo].[ProductosBase] ([idProductoBase]),
    CONSTRAINT [FK__Productos__idTip__22FF2F51] FOREIGN KEY ([idTipoVentaMed]) REFERENCES [dbo].[TiposVentaMedicamento] ([idTipoVentaMed]),
    CONSTRAINT [FK__Productos__idVia__220B0B18] FOREIGN KEY ([idViaAdm]) REFERENCES [dbo].[ViasDeAdministracion] ([idViaAdm])
);


GO

