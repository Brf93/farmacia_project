CREATE TABLE [dbo].[TipoFormaGalenica] (
    [idTipo] TINYINT      IDENTITY (1, 1) NOT NULL,
    [tipo]   VARCHAR (50) NOT NULL,
    PRIMARY KEY CLUSTERED ([idTipo] ASC),
    UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

