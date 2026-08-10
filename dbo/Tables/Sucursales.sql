CREATE TABLE [dbo].[Sucursales] (
    [idSucursal]  INT           NOT NULL,
    [nomSucursal] VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__Sucursal__F707694C9CB1AF86] PRIMARY KEY CLUSTERED ([idSucursal] ASC),
    CONSTRAINT [FK__Sucursale__idSuc__79FD19BE] FOREIGN KEY ([idSucursal]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [UQ_NomSucrursal] UNIQUE NONCLUSTERED ([nomSucursal] ASC)
);


GO

