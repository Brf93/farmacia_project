CREATE TABLE [dbo].[RolesUsuarios] (
    [idRol] INT           IDENTITY (1, 1) NOT NULL,
    [rol]   VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__RolesUsu__3C872F7663A57090] PRIMARY KEY CLUSTERED ([idRol] ASC),
    CONSTRAINT [UQ_rolUsuario] UNIQUE NONCLUSTERED ([rol] ASC)
);


GO

