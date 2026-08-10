CREATE TABLE [dbo].[Ciudades] (
    [idCiudad]    INT           IDENTITY (1, 1) NOT NULL,
    [idProvincia] INT           NOT NULL,
    [Ciudad]      VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__Ciudades__AEA2A71BE589DF15] PRIMARY KEY CLUSTERED ([idCiudad] ASC),
    CONSTRAINT [FK__Ciudades__idProv__178D7CA5] FOREIGN KEY ([idProvincia]) REFERENCES [dbo].[Provincias] ([idProvincia])
);


GO

