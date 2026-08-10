CREATE TABLE [dbo].[Entidades] (
    [idEntidad]     INT IDENTITY (1, 1) NOT NULL,
    [idTipoEntidad] INT NOT NULL,
    CONSTRAINT [PK__Entidade__21AE610622A75543] PRIMARY KEY CLUSTERED ([idEntidad] ASC),
    CONSTRAINT [FK__Entidades__idTip__27C3E46E] FOREIGN KEY ([idTipoEntidad]) REFERENCES [dbo].[TiposEntidades] ([idTipoEntidad])
);


GO

