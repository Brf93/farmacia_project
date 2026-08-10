CREATE TABLE [dbo].[FacturasOOSS] (
    [IdFacturaOOSS]      INT    IDENTITY (1, 1) NOT NULL,
    [idFactura]          INT    NOT NULL,
    [idAfiliado]         INT    NOT NULL,
    [codigoAutorizacion] BIGINT NOT NULL,
    [idReceta]           INT    NOT NULL,
    CONSTRAINT [PK__Facturas__A712336D8365C1D2] PRIMARY KEY CLUSTERED ([IdFacturaOOSS] ASC),
    CONSTRAINT [FK__FacturasO__idAfi__3118447E] FOREIGN KEY ([idAfiliado]) REFERENCES [dbo].[Afiliados] ([idAfiliado]),
    CONSTRAINT [FK__FacturasO__idFac__30242045] FOREIGN KEY ([idFactura]) REFERENCES [dbo].[Facturas] ([idFactura]),
    CONSTRAINT [FK__FacturasO__idRec__320C68B7] FOREIGN KEY ([idReceta]) REFERENCES [dbo].[RecetasMedicas] ([idReceta])
);


GO

