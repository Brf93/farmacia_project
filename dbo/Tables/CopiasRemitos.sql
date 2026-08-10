CREATE TABLE [dbo].[CopiasRemitos] (
    [idCopiaTipo] INT           IDENTITY (1, 1) NOT NULL,
    [copia]       VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__CopiasRe__07F73585AD0FC12F] PRIMARY KEY CLUSTERED ([idCopiaTipo] ASC),
    CONSTRAINT [UQ_Copia] UNIQUE NONCLUSTERED ([copia] ASC)
);


GO

