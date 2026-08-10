CREATE TABLE [dbo].[OrdenesDeCompra] (
    [idOrdenCompra]      INT      IDENTITY (1, 1) NOT NULL,
    [idEntidadProveedor] INT      NOT NULL,
    [idEntidadSucursal]  INT      NOT NULL,
    [fechaOC]            DATETIME NOT NULL,
    CONSTRAINT [PK__OrdenesD__54355884093FF7F7] PRIMARY KEY CLUSTERED ([idOrdenCompra] ASC),
    CONSTRAINT [FK__OrdenesDe__idEnt__49E3F248] FOREIGN KEY ([idEntidadProveedor]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__OrdenesDe__idEnt__4AD81681] FOREIGN KEY ([idEntidadSucursal]) REFERENCES [dbo].[Entidades] ([idEntidad])
);


GO

