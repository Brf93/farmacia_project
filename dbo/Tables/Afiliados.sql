CREATE TABLE [dbo].[Afiliados] (
    [idAfiliado]       INT IDENTITY (1, 1) NOT NULL,
    [idObraSocial]     INT NOT NULL,
    [idEntidadCliente] INT NOT NULL,
    [nroAfiliado]      INT NOT NULL,
    CONSTRAINT [PK__Afiliado__9E5D63C69F2A7CF6] PRIMARY KEY CLUSTERED ([idAfiliado] ASC),
    CONSTRAINT [FK__Afiliados__idEnt__0A338187] FOREIGN KEY ([idEntidadCliente]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Afiliados__idObr__093F5D4E] FOREIGN KEY ([idObraSocial]) REFERENCES [dbo].[obrasSociales] ([idObraSocial]),
    CONSTRAINT [UQ_nroAfiliado] UNIQUE NONCLUSTERED ([nroAfiliado] ASC)
);


GO

