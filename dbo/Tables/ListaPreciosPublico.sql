CREATE TABLE [dbo].[ListaPreciosPublico] (
    [idListaPreciosPublico] INT      NOT NULL,
    [fechaInicioVigencia]   DATETIME NOT NULL,
    [fechaFinVigencia]      DATETIME NOT NULL,
    [estado]                BIT      NOT NULL,
    CONSTRAINT [PK__ListaPre__8260794F0D166A3E] PRIMARY KEY CLUSTERED ([idListaPreciosPublico] ASC),
    CONSTRAINT [CK_VigenciaListaPublico] CHECK ([fechaFinVigencia]>[fechaInicioVigencia]),
    CONSTRAINT [FK__ListaPrec__idLis__1387E197] FOREIGN KEY ([idListaPreciosPublico]) REFERENCES [dbo].[ListasOrigen] ([idListaOrigen])
);


GO

