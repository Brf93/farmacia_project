CREATE TABLE [dbo].[RecetasMedicas] (
    [idReceta]              INT           IDENTITY (1, 1) NOT NULL,
    [idEntidadMedico]       INT           NOT NULL,
    [idEntidadCliente]      INT           NOT NULL,
    [idObraSocial]          INT           NOT NULL,
    [idEntidadCentroMedico] INT           NOT NULL,
    [dxTLibre]              VARCHAR (120) NOT NULL,
    [rpTLibre]              VARCHAR (120) NOT NULL,
    [idPrincipioActivo]     INT           NOT NULL,
    [cantidadFormaGalenica] INT           NOT NULL,
    [idFormaGalenica]       INT           NOT NULL,
    CONSTRAINT [PK__RecetasM__7D03FC810692BB0A] PRIMARY KEY CLUSTERED ([idReceta] ASC),
    CONSTRAINT [FK__RecetasMe__idEnt__6A50C1DA] FOREIGN KEY ([idEntidadMedico]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__RecetasMe__idEnt__6C390A4C] FOREIGN KEY ([idEntidadCliente]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__RecetasMe__idEnt__6E2152BE] FOREIGN KEY ([idEntidadCentroMedico]) REFERENCES [dbo].[Entidades] ([idEntidad]),
    CONSTRAINT [FK__RecetasMe__idFor__70099B30] FOREIGN KEY ([idFormaGalenica]) REFERENCES [dbo].[FormasGalenicas] ([idFormaGalenica]),
    CONSTRAINT [FK__RecetasMe__idObr__6D2D2E85] FOREIGN KEY ([idObraSocial]) REFERENCES [dbo].[obrasSociales] ([idObraSocial]),
    CONSTRAINT [FK__RecetasMe__idPri__6F1576F7] FOREIGN KEY ([idPrincipioActivo]) REFERENCES [dbo].[PrincipiosActivos] ([idPrincipioActivo])
);


GO

