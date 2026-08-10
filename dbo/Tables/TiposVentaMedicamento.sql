CREATE TABLE [dbo].[TiposVentaMedicamento] (
    [idTipoVentaMed] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]           VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__TiposVen__E48E9E84233C7FBF] PRIMARY KEY CLUSTERED ([idTipoVentaMed] ASC),
    CONSTRAINT [UQ_TipoVentaMed] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

