CREATE TABLE [dbo].[TiposDeImpuestos] (
    [idTipoImpuesto] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]           VARCHAR (120) NULL,
    CONSTRAINT [PK__TiposDeI__04FBFCD9970244EC] PRIMARY KEY CLUSTERED ([idTipoImpuesto] ASC),
    CONSTRAINT [UQ_TiposDeImpuestos_tipo] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

