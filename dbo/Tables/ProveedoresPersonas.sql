CREATE TABLE [dbo].[ProveedoresPersonas] (
    [idProveedorPersona] INT           NOT NULL,
    [idTipoIdFiscal]     INT           NOT NULL,
    [nroFiscal]          VARCHAR (20)  NOT NULL,
    [nomProv]            VARCHAR (120) NOT NULL,
    [apeProv]            VARCHAR (120) NOT NULL,
    [estado]             BIT           NOT NULL,
    [CUIT_CUIL]          VARCHAR (20)  NOT NULL,
    [fechaAlta]          DATETIME      NOT NULL,
    CONSTRAINT [PK__Proveedo__6793A667854B0227] PRIMARY KEY CLUSTERED ([idProveedorPersona] ASC),
    CONSTRAINT [FK__Proveedor__idPro__7BE56230] FOREIGN KEY ([idProveedorPersona]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Proveedor__idTip__0662F0A3] FOREIGN KEY ([idTipoIdFiscal]) REFERENCES [dbo].[TiposIdFiscal] ([idTipoIdFiscal])
);


GO

