CREATE TABLE [dbo].[Provincias] (
    [idProvincia] INT           IDENTITY (1, 1) NOT NULL,
    [idPais]      INT           NOT NULL,
    [Provincia]   VARCHAR (120) NULL,
    CONSTRAINT [PK__Provinci__5F9F113C660A96AD] PRIMARY KEY CLUSTERED ([idProvincia] ASC),
    CONSTRAINT [FK__Provincia__idPai__1881A0DE] FOREIGN KEY ([idPais]) REFERENCES [dbo].[Paises] ([idPais])
);


GO

