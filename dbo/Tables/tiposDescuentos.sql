CREATE TABLE [dbo].[tiposDescuentos] (
    [idTipoDescuento] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]            VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__tiposDes__BE13DAFA8DC9DC3B] PRIMARY KEY CLUSTERED ([idTipoDescuento] ASC),
    CONSTRAINT [UQ_TiposDescuento] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

