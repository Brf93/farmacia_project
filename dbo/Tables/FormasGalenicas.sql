CREATE TABLE [dbo].[FormasGalenicas] (
    [idFormaGalenica] INT           IDENTITY (1, 1) NOT NULL,
    [forma]           VARCHAR (50)  NOT NULL,
    [descripcion]     VARCHAR (100) NOT NULL,
    [idTipo]          TINYINT       NOT NULL,
    CONSTRAINT [PK__FormasGa__BDD69606F253772A] PRIMARY KEY CLUSTERED ([idFormaGalenica] ASC),
    CONSTRAINT [FK_FormasGalenicas_Tipo] FOREIGN KEY ([idTipo]) REFERENCES [dbo].[TipoFormaGalenica] ([idTipo])
);


GO

