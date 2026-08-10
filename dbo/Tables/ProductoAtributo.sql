CREATE TABLE [dbo].[ProductoAtributo] (
    [idProductoSKU] INT             NOT NULL,
    [idAtributo]    INT             NOT NULL,
    [valorTxt]      VARCHAR (50)    NULL,
    [valorNumero]   DECIMAL (18, 2) NULL,
    [idOpcion]      INT             NOT NULL,
    [valorFecha]    DATETIME        NULL,
    [valorBool]     BIT             NULL,
    PRIMARY KEY CLUSTERED ([idProductoSKU] ASC),
    CONSTRAINT [CK_ProductosBaseValorNro] CHECK ([valorNumero]>(0)),
    FOREIGN KEY ([idOpcion]) REFERENCES [dbo].[AtributosOpciones] ([idOpcion]),
    CONSTRAINT [FK__ProductoA__idAtr__10E07F16] FOREIGN KEY ([idAtributo]) REFERENCES [dbo].[Atributos] ([idAtributo])
);


GO

