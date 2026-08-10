CREATE TABLE [dbo].[TiposCodigosBarras] (
    [idTipoCodBarra] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]           VARCHAR (120) NULL,
    CONSTRAINT [PK__TiposCod__0B5F6C9010170303] PRIMARY KEY CLUSTERED ([idTipoCodBarra] ASC),
    CONSTRAINT [UQ_TiposCodigosBarras_tipo] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

