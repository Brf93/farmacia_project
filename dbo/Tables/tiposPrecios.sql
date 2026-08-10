CREATE TABLE [dbo].[tiposPrecios] (
    [idOrigenTipo] INT           IDENTITY (1, 1) NOT NULL,
    [tipo]         VARCHAR (120) NOT NULL,
    CONSTRAINT [PK__tiposPre__7860992D5908CA17] PRIMARY KEY CLUSTERED ([idOrigenTipo] ASC),
    CONSTRAINT [UQ_TipoPrecio] UNIQUE NONCLUSTERED ([tipo] ASC)
);


GO

