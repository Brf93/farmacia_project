CREATE TYPE [dbo].[TVP_DescuentosOOSS] AS TABLE (
    [idDetalleListaPublico] INT            NOT NULL,
    [idPlanObraSocial]      INT            NOT NULL,
    [porcentajeCobertura]   DECIMAL (5, 2) NOT NULL,
    [fechaFinVigencia]      DATETIME       NULL);


GO

