CREATE TABLE [dbo].[EstadosPedidos] (
    [idEstadoPedido] INT          IDENTITY (1, 1) NOT NULL,
    [estadoPedido]   VARCHAR (30) NOT NULL,
    CONSTRAINT [PK__EstadosP__E0BFAD0F47923557] PRIMARY KEY CLUSTERED ([idEstadoPedido] ASC),
    CONSTRAINT [UQ_estadoPedido] UNIQUE NONCLUSTERED ([estadoPedido] ASC)
);


GO

