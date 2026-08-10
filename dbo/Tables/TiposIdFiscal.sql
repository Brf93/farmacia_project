CREATE TABLE [dbo].[TiposIdFiscal] (
    [idTipoIdFiscal] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]           VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__TiposIdF__3B66DFF4B5298B7B] PRIMARY KEY CLUSTERED ([idTipoIdFiscal] ASC),
    CONSTRAINT [UQ_TipoIdFiscal] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

