CREATE TABLE [dbo].[DomiciliosEntidades] (
    [idDomicilio] INT NOT NULL,
    [idEntidad]   INT NOT NULL,
    [estado]      BIT NOT NULL,
    CONSTRAINT [PK__Domicili__7F6CE3D91E99CB51] PRIMARY KEY CLUSTERED ([idDomicilio] ASC, [idEntidad] ASC),
    CONSTRAINT [FK__Domicilio__idDom__29AC2CE0] FOREIGN KEY ([idDomicilio]) REFERENCES [dbo].[Domicilios] ([idDomicilio]),
    CONSTRAINT [FK__Domicilio__idEnt__28B808A7] FOREIGN KEY ([idEntidad]) REFERENCES [dbo].[Entidades] ([idEntidad])
);


GO

