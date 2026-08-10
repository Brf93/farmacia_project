CREATE TABLE [dbo].[Atributos] (
    [idAtributo]       INT          IDENTITY (1, 1) NOT NULL,
    [nombreAtributo]   VARCHAR (60) NOT NULL,
    [idTipoAtributo]   INT          NOT NULL,
    [idUnidadDeMedida] INT          NOT NULL,
    [activoAtr]        BIT          NOT NULL,
    CONSTRAINT [PK__Atributo__7AF3EE1D5B59C865] PRIMARY KEY CLUSTERED ([idAtributo] ASC),
    CONSTRAINT [FK__Atributos__idTip__0E04126B] FOREIGN KEY ([idTipoAtributo]) REFERENCES [dbo].[TiposAtributos] ([idTipoAtributo]),
    CONSTRAINT [FK__Atributos__idUni__0EF836A4] FOREIGN KEY ([idUnidadDeMedida]) REFERENCES [dbo].[UnidadesDeMedida] ([idUnidadDeMedida])
);


GO

