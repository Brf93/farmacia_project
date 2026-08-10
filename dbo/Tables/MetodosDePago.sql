CREATE TABLE [dbo].[MetodosDePago] (
    [idMetodoPago] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]         VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__MetodosD__817BFC320E0C25FE] PRIMARY KEY CLUSTERED ([idMetodoPago] ASC),
    CONSTRAINT [UQ_MetodosDePago_tipo] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

