CREATE TABLE [dbo].[TiposFacturas] (
    [idTipoFactura] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]          VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__TiposFac__8612AF5EBF16D0A8] PRIMARY KEY CLUSTERED ([idTipoFactura] ASC),
    CONSTRAINT [UQ_FacturasTipo] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

