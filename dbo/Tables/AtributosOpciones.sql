CREATE TABLE [dbo].[AtributosOpciones] (
    [idOpcion]   INT            NOT NULL,
    [idAtributo] INT            NOT NULL,
    [valor]      DECIMAL (8, 2) NULL,
    [activo]     BIT            NULL,
    PRIMARY KEY CLUSTERED ([idOpcion] ASC),
    CONSTRAINT [FK__Atributos__idAtr__0FEC5ADD] FOREIGN KEY ([idAtributo]) REFERENCES [dbo].[Atributos] ([idAtributo])
);


GO

