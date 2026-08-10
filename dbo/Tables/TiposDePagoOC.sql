CREATE TABLE [dbo].[TiposDePagoOC] (
    [idTipoPagoOC] INT          IDENTITY (1, 1) NOT NULL,
    [tipo]         VARCHAR (30) NOT NULL,
    CONSTRAINT [PK__TiposDeP__91967E5CBFA566EE] PRIMARY KEY CLUSTERED ([idTipoPagoOC] ASC),
    CONSTRAINT [UQ_TiposDePagoOC_tipo] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

