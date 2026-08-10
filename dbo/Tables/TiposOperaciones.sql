CREATE TABLE [dbo].[TiposOperaciones] (
    [idTipoOperacion] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]            VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__TiposOpe__B58B66CC50A16A78] PRIMARY KEY CLUSTERED ([idTipoOperacion] ASC),
    CONSTRAINT [UQ_tipoOperaciones] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

