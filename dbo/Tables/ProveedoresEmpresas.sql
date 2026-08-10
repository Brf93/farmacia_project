CREATE TABLE [dbo].[ProveedoresEmpresas] (
    [idProveedorEmpresa] INT           NOT NULL,
    [CUIT]               VARCHAR (20)  NOT NULL,
    [estado]             BIT           NOT NULL,
    [razonSocial]        VARCHAR (120) NOT NULL,
    [fechaAlta]          DATETIME      NOT NULL,
    CONSTRAINT [PK__Proveedo__0111166848DC627F] PRIMARY KEY CLUSTERED ([idProveedorEmpresa] ASC),
    CONSTRAINT [FK__Proveedor__idPro__7AF13DF7] FOREIGN KEY ([idProveedorEmpresa]) REFERENCES [dbo].[Entidades] ([idEntidad])
);


GO

