CREATE TABLE [dbo].[Organizaciones] (
    [idOrganizacion] INT           NOT NULL,
    [razonSocial]    VARCHAR (120) NOT NULL,
    [idPais]         INT           NOT NULL,
    [estado]         BIT           NOT NULL,
    CONSTRAINT [PK__Organiza__E31291EE20048025] PRIMARY KEY CLUSTERED ([idOrganizacion] ASC),
    CONSTRAINT [FK__Organizac__idOrg__26CFC035] FOREIGN KEY ([idOrganizacion]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [fk_idPaisOrg] FOREIGN KEY ([idPais]) REFERENCES [dbo].[Paises] ([idPais]),
    CONSTRAINT [UQ_razonSocial] UNIQUE NONCLUSTERED ([razonSocial] ASC)
);


GO

