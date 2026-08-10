CREATE TABLE [dbo].[ListaPreciosProveedor] (
    [idListaPreciosProveedor] INT      NOT NULL,
    [fechaInicioVigencia]     DATETIME NOT NULL,
    [fechaFinVigencia]        DATETIME NOT NULL,
    [estado]                  BIT      NOT NULL,
    CONSTRAINT [PK__ListaPre__088431B0F8FB89B1] PRIMARY KEY CLUSTERED ([idListaPreciosProveedor] ASC),
    CONSTRAINT [CK_VigenciaListaProveedor] CHECK ([fechaFinVigencia]>[fechaInicioVigencia]),
    CONSTRAINT [FK__ListaPrec__idLis__0539C240] FOREIGN KEY ([idListaPreciosProveedor]) REFERENCES [dbo].[ListasOrigen] ([idListaOrigen])
);


GO

