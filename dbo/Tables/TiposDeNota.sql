CREATE TABLE [dbo].[TiposDeNota] (
    [idTipoNota] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]       VARCHAR (120) NULL,
    CONSTRAINT [PK__TiposDeN__63D108B41B694676] PRIMARY KEY CLUSTERED ([idTipoNota] ASC),
    CONSTRAINT [UQ_TipoNota] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

