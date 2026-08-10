CREATE TABLE [dbo].[Usuarios] (
    [idUsuario]     UNIQUEIDENTIFIER NOT NULL,
    [idEntidad]     INT              NOT NULL,
    [fechaCreacion] DATETIME         NOT NULL,
    [idRol]         INT              NOT NULL,
    CONSTRAINT [PK_Usuarios] PRIMARY KEY CLUSTERED ([idUsuario] ASC),
    CONSTRAINT [FK__Usuarios__idEnti__25DB9BFC] FOREIGN KEY ([idEntidad]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Usuarios__idRol__24E777C3] FOREIGN KEY ([idRol]) REFERENCES [dbo].[RolesUsuarios] ([idRol])
);


GO

