CREATE TABLE [dbo].[ProductoAtributo] (
    [idProductoSKU] INT             NOT NULL,
    [idAtributo]    INT             NOT NULL,
    [valorTxt]      VARCHAR (50)    NULL,
    [valorNumero]   DECIMAL (18, 2) NULL,
    -- Nullable: un atributo de texto, numero, fecha o booleano libre no tiene opcion
    -- de lista. Con NOT NULL habia que inventar una opcion para cualquier atributo
    -- que no fuera de lista, contradiciendo el proposito del modelo EAV.
    [idOpcion]      INT             NULL,
    [valorFecha]    DATETIME        NULL,
    [valorBool]     BIT             NULL,
    -- PK compuesta: antes era solo (idProductoSKU), lo que limitaba cada SKU a UN
    -- unico atributo y hacia inutil la tabla. La clave natural es producto + atributo.
    CONSTRAINT [PK_ProductoAtributo] PRIMARY KEY CLUSTERED ([idProductoSKU] ASC, [idAtributo] ASC),
    CONSTRAINT [CK_ProductosBaseValorNro] CHECK ([valorNumero]>(0)),
    FOREIGN KEY ([idOpcion]) REFERENCES [dbo].[AtributosOpciones] ([idOpcion]),
    -- Faltaba: sin este FK se podian cargar atributos de productos inexistentes.
    CONSTRAINT [FK_ProductoAtributo_ProductosSKU] FOREIGN KEY ([idProductoSKU]) REFERENCES [dbo].[ProductosSKU] ([idProductoSKU]),
    CONSTRAINT [FK__ProductoA__idAtr__10E07F16] FOREIGN KEY ([idAtributo]) REFERENCES [dbo].[Atributos] ([idAtributo])
);


GO

