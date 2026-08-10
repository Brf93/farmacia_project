CREATE TABLE [dbo].[Facturas] (
    [idFactura]         INT          IDENTITY (1, 1) NOT NULL,
    [idTipoFactura]     INT          NOT NULL,
    [idPtoVenta]        INT          NOT NULL,
    [nroFactura]        VARCHAR (20) NOT NULL,
    [idEntidadCliente]  INT          NOT NULL,
    [idEntidadSucursal] INT          NOT NULL,
    [fechaFactura]      DATETIME     NOT NULL,
    [idCondicionIVA]    INT          NOT NULL,
    [CUIT_CUIL]         VARCHAR (20) NOT NULL,
    [conOOSS]           BIT          NOT NULL,
    CONSTRAINT [PK__Facturas__3CD5687E653FC6C0] PRIMARY KEY CLUSTERED ([idFactura] ASC),
    CONSTRAINT [FK__Facturas__idCond__7CA47C3F] FOREIGN KEY ([idCondicionIVA]) REFERENCES [dbo].[condicionesFrenteIVA] ([idCondicionIVA]),
    CONSTRAINT [FK__Facturas__idEnti__36D11DD4] FOREIGN KEY ([idEntidadCliente]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Facturas__idEnti__37C5420D] FOREIGN KEY ([idEntidadSucursal]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__Facturas__idTipo__35DCF99B] FOREIGN KEY ([idTipoFactura]) REFERENCES [dbo].[TiposFacturas] ([idTipoFactura]),
    CONSTRAINT [fk_idPtoVenta] FOREIGN KEY ([idPtoVenta]) REFERENCES [dbo].[PuntosDeVenta] ([idPuntoVenta])
);


GO

