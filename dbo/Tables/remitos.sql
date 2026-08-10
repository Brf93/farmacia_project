CREATE TABLE [dbo].[remitos] (
    [idRemito]           INT           IDENTITY (1, 1) NOT NULL,
    [idTipoRemito]       INT           NOT NULL,
    [idClaseRemito]      INT           NOT NULL,
    [ptoEmision]         INT           NOT NULL,
    [nroRemito]          INT           NOT NULL,
    [idEntidadProveedor] INT           NOT NULL,
    [idEntidadSucursal]  INT           NOT NULL,
    [fechaEmision]       DATETIME      NOT NULL,
    [fechaVencimiento]   DATETIME      NOT NULL,
    [idCondicionIVA]     INT           NOT NULL,
    [leyenda]            VARCHAR (400) NULL,
    [idOrdenCompra]      INT           NOT NULL,
    CONSTRAINT [PK__remitos__80581C68E7FEE54A] PRIMARY KEY CLUSTERED ([idRemito] ASC),
    CONSTRAINT [CK_remitosFechas] CHECK ([fechaEmision]<=[fechaVencimiento]),
    CONSTRAINT [FK__remitos__idClase__451F3D2B] FOREIGN KEY ([idClaseRemito]) REFERENCES [dbo].[ClasesRemitos] ([idClaseRemito]),
    CONSTRAINT [FK__remitos__idCondi__4DB4832C] FOREIGN KEY ([idCondicionIVA]) REFERENCES [dbo].[condicionesFrenteIVA] ([idCondicionIVA]),
    CONSTRAINT [FK__remitos__idEntid__46136164] FOREIGN KEY ([idEntidadProveedor]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__remitos__idEntid__4707859D] FOREIGN KEY ([idEntidadSucursal]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__remitos__idOrden__47FBA9D6] FOREIGN KEY ([idOrdenCompra]) REFERENCES [dbo].[OrdenesDeCompra] ([idOrdenCompra]),
    CONSTRAINT [FK__remitos__idTipoR__442B18F2] FOREIGN KEY ([idTipoRemito]) REFERENCES [dbo].[TiposRemitos] ([idTipoRemito])
);


GO

