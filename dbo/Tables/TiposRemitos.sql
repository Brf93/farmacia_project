CREATE TABLE [dbo].[TiposRemitos] (
    [idTipoRemito] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]         VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__TiposRem__98823316A3651178] PRIMARY KEY CLUSTERED ([idTipoRemito] ASC),
    CONSTRAINT [UQ_tipoRemito] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

