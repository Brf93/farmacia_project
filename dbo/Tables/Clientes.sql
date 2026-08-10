CREATE TABLE [dbo].[Clientes] (
    [idCliente]       INT           NOT NULL,
    [idTipoIdFiscal]  INT           NOT NULL,
    [nroFiscal]       VARCHAR (20)  NOT NULL,
    [nomCliente]      VARCHAR (120) NOT NULL,
    [apeCliente]      VARCHAR (120) NOT NULL,
    [estado]          BIT           NOT NULL,
    [fechaAlta]       DATETIME      NOT NULL,
    [fechaNacimiento] DATE          NOT NULL,
    CONSTRAINT [PK__Clientes__885457EE1938588D] PRIMARY KEY CLUSTERED ([idCliente] ASC),
    CONSTRAINT [FK__Clientes__idClie__7908F585] FOREIGN KEY ([idCliente]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Clientes__idTipo__056ECC6A] FOREIGN KEY ([idTipoIdFiscal]) REFERENCES [dbo].[TiposIdFiscal] ([idTipoIdFiscal]),
    CONSTRAINT [UQ_nroFiscal] UNIQUE NONCLUSTERED ([nroFiscal] ASC)
);


GO

