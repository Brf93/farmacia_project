CREATE TABLE [dbo].[Credenciales] (
    [idCredencial] INT              IDENTITY (1, 1) NOT NULL,
    [idUsuario]    UNIQUEIDENTIFIER NOT NULL,
    [password]     VARCHAR (120)    NOT NULL,
    CONSTRAINT [PK__Credenci__61F30D66C2AB5FBB] PRIMARY KEY CLUSTERED ([idCredencial] ASC),
    CONSTRAINT [fk_IdUsuario] FOREIGN KEY ([idUsuario]) REFERENCES [dbo].[Usuarios] ([idUsuario])
);


GO

