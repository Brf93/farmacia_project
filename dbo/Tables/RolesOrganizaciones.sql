CREATE TABLE [dbo].[RolesOrganizaciones] (
    [idRolOrg] INT           IDENTITY (1, 1) NOT NULL,
    [rol]      VARCHAR (120) NULL,
    CONSTRAINT [PK__RolesOrg__C7B190E31C6543A7] PRIMARY KEY CLUSTERED ([idRolOrg] ASC),
    CONSTRAINT [UQ_RolesOrganizaciones] UNIQUE NONCLUSTERED ([idRolOrg] ASC)
);


GO

