CREATE TABLE [dbo].[PuntosDeVenta] (
    [idPuntoVenta]      INT          IDENTITY (1, 1) NOT NULL,
    [idEntidadSucursal] INT          NOT NULL,
    [códigoPV]          VARCHAR (20) NOT NULL,
    [activo]            BIT          NOT NULL,
    CONSTRAINT [pk_IdPuntoVenta] PRIMARY KEY CLUSTERED ([idPuntoVenta] ASC),
    CONSTRAINT [fk_idEntidadSucursal] FOREIGN KEY ([idEntidadSucursal]) REFERENCES [dbo].[Entidades] ([idEntidad])
);


GO

