CREATE TABLE [dbo].[TiposAtributos] (
    [idTipoAtributo] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]           VARCHAR (120) NULL,
    CONSTRAINT [PK__TiposAtr__918AC2D6888828A8] PRIMARY KEY CLUSTERED ([idTipoAtributo] ASC),
    CONSTRAINT [UQ_TiposAtributos_tipo] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

