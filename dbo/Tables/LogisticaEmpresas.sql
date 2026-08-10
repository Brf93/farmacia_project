CREATE TABLE [dbo].[LogisticaEmpresas] (
    [idEntidadEmpresaLog] INT           NOT NULL,
    [CUIT]                VARCHAR (20)  NOT NULL,
    [estado]              BIT           NOT NULL,
    [razonSocial]         VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__Logistic__1F886E737DEFA182] PRIMARY KEY CLUSTERED ([idEntidadEmpresaLog] ASC),
    CONSTRAINT [FK__Logistica__idEnt__7EC1CEDB] FOREIGN KEY ([idEntidadEmpresaLog]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [UQ_CUIT] UNIQUE NONCLUSTERED ([CUIT] ASC),
    CONSTRAINT [UQ_RazonSocialLog] UNIQUE NONCLUSTERED ([razonSocial] ASC)
);


GO

