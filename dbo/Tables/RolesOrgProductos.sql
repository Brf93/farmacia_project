CREATE TABLE [dbo].[RolesOrgProductos] (
    [idRolOrgProductos] INT NOT NULL,
    [idRolOrg]          INT NOT NULL,
    [idOrganizacion]    INT NOT NULL,
    [idProductoBase]    INT NOT NULL,
    PRIMARY KEY CLUSTERED ([idRolOrgProductos] ASC),
    CONSTRAINT [FK__RolesOrgP__idOrg__789EE131] FOREIGN KEY ([idOrganizacion]) REFERENCES [dbo].[Organizaciones] ([idOrganizacion]),
    CONSTRAINT [FK__RolesOrgP__idPro__7993056A] FOREIGN KEY ([idProductoBase]) REFERENCES [dbo].[ProductosBase] ([idProductoBase]),
    CONSTRAINT [FK__RolesOrgP__idRol__77AABCF8] FOREIGN KEY ([idRolOrg]) REFERENCES [dbo].[RolesOrganizaciones] ([idRolOrg])
);


GO

