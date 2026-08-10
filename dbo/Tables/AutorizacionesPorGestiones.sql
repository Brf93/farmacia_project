CREATE TABLE [dbo].[AutorizacionesPorGestiones] (
    [idAutorizacion] INT NOT NULL,
    [idGestion]      INT NOT NULL,
    CONSTRAINT [PK__Autoriza__03CFB86AEE5852C2] PRIMARY KEY CLUSTERED ([idAutorizacion] ASC, [idGestion] ASC),
    CONSTRAINT [FK__Autorizac__idAut__14B10FFA] FOREIGN KEY ([idAutorizacion]) REFERENCES [dbo].[Autorizaciones] ([idAutorizacion]),
    CONSTRAINT [FK__Autorizac__idGes__13BCEBC1] FOREIGN KEY ([idGestion]) REFERENCES [dbo].[Gestiones] ([idGestion])
);


GO

