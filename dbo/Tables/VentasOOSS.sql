CREATE TABLE [dbo].[VentasOOSS] (
    [IdVentaOSS]         INT    IDENTITY (1, 1) NOT NULL,
    [idVenta]            INT    NOT NULL,
    [idAfiliado]         INT    NOT NULL,
    [codigoAutorizacion] BIGINT NOT NULL,
    [idReceta]           INT    NOT NULL,
    CONSTRAINT [PK__VentasOO__515C4A9BB01F5AEE] PRIMARY KEY CLUSTERED ([IdVentaOSS] ASC),
    CONSTRAINT [FK__VentasOOS__idAfi__33F4B129] FOREIGN KEY ([idAfiliado]) REFERENCES [dbo].[Afiliados] ([idAfiliado]),
    CONSTRAINT [FK__VentasOOS__idRec__34E8D562] FOREIGN KEY ([idReceta]) REFERENCES [dbo].[RecetasMedicas] ([idReceta]),
    CONSTRAINT [FK__VentasOOS__idVen__33008CF0] FOREIGN KEY ([idVenta]) REFERENCES [dbo].[Ventas] ([IdVenta])
);


GO

