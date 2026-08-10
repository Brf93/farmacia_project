CREATE TABLE [dbo].[ListaPreciosDescuento] (
    [idListaPreciosDescuento] INT      IDENTITY (1, 1) NOT NULL,
    [fechaInicioVigencia]     DATETIME NOT NULL,
    [fechaFinVigencia]        DATETIME NOT NULL,
    [estado]                  BIT      NOT NULL,
    CONSTRAINT [PK__ListaPre__9677CA39E9351808] PRIMARY KEY CLUSTERED ([idListaPreciosDescuento] ASC),
    CONSTRAINT [CK_VigenciaListaDescuento] CHECK ([fechaFinVigencia]>[fechaInicioVigencia])
);


GO

