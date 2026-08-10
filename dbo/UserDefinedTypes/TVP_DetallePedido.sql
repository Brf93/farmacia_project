CREATE TYPE [dbo].[TVP_DetallePedido] AS TABLE (
    [idProductoSKU]         INT             NOT NULL,
    [cantidad]              INT             NOT NULL,
    [idDetalleListaPublico] INT             NOT NULL,
    [idMetodoPago]          INT             NOT NULL,
    [montoPago]             DECIMAL (18, 2) NOT NULL,
    [observ]                VARCHAR (400)   NOT NULL,
    [idDivisa]              INT             NOT NULL);


GO

