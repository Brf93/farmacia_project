CREATE TABLE [dbo].[Almacenes] (
    [idAlmacen]         INT           IDENTITY (1, 1) NOT NULL,
    [nombreAlmacen]     VARCHAR (120) NOT NULL,
    [idEntidadSucursal] INT           NOT NULL,
    CONSTRAINT [PK__Almacene__5FC485CF1343CE3A] PRIMARY KEY CLUSTERED ([idAlmacen] ASC),
    CONSTRAINT [FK__Almacenes__idEnt__0D0FEE32] FOREIGN KEY ([idEntidadSucursal]) REFERENCES [dbo].[Entidades] ([idEntidad])
);


GO

