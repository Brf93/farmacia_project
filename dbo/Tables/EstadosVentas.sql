CREATE TABLE [dbo].[EstadosVentas] (
    [idEstadoVenta] INT          IDENTITY (1, 1) NOT NULL,
    [estadoVenta]   VARCHAR (30) NOT NULL,
    CONSTRAINT [PK__EstadosV__0B15BAB5BFB7977B] PRIMARY KEY CLUSTERED ([idEstadoVenta] ASC),
    CONSTRAINT [UQ_estadoVenta] UNIQUE NONCLUSTERED ([estadoVenta] ASC)
);


GO

