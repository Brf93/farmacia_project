CREATE TABLE [dbo].[NotasComerciales] (
    [idNota]     INT NOT NULL,
    [idTipoNota] INT NOT NULL,
    PRIMARY KEY CLUSTERED ([idNota] ASC),
    CONSTRAINT [FK__NotasCome__idTip__63D8CE75] FOREIGN KEY ([idTipoNota]) REFERENCES [dbo].[TiposDeNota] ([idTipoNota])
);


GO

