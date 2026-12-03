CREATE TABLE vendas.Clientes (
    ClienteID INT IDENTITY(1,1),
    Nome NVARCHAR(120) NOT NULL,
    NIF CHAR(9) NOT NULL CONSTRAINT UQ_Clientes_NIF UNIQUE,
    CIDADE NVARCHAR(60) NULL,
    LimiteCredito DECIMAL(10,2) NOT NULL
        CONSTRAINT DF_Clientes_LimiteCredito DEFAULT 5000.00,
    Ativo BIT NOT NULL CONSTRAINT DF_Clientes_Ativo DEFAULT 1,
    CONSTRAINT PK_Clientes PRIMARY KEY (ClienteID)
);

CREATE TABLE vendas.Produtos(
    ProdutoID INT IDENTITY (1,1),
    Descricao NVARCHAR(120) NOT NULL,
    PrecoUnit DECIMAL(10,2) NOT NULL
        CONSTRAINT CK_Produtos_PrecoUnit CHECK (PrecoUnit >= 0),
    Stock INT NOT NULL CONSTRAINT DF_Produtos_Stock DEFAULT 0,
    CONSTRAINT PK_Produtos PRIMARY KEY (ProdutoID)
);
CREATE TABLE vendas.Encomendas (
    EncomendaID INT IDENTITY (1,1),
    ClienteID INT NOT NULL,
    DataEncomenda DATE NOT NULL
        CONSTRAINT DF_Encomendas_Data DEFAULT CAST(SYSDATETIME() AS DATE),
    Estado NVARCHAR(50) NOT NULL
        CONSTRAINT DF_Encomendas_Estado DEFAULT N'Aberta',
    CONSTRAINT PK_Encomendas PRIMARY KEY (EncomendaID),
    CONSTRAINT FK_Encomendas_Clientes FOREIGN KEY (ClienteID)
        REFERENCES vendas.Clientes(ClienteID));


CREATE TABLE vendas.LinhasEncomenda (
    EncomendaID INT NOT NULL,
    ProdutoID INT NOT NULL,
    Quantidade INT NOT NULL
        CONSTRAINT CK_LinhasEncomenda_Quantidade CHECK (Quantidade > 0),
    CONSTRAINT PK_LinhasEncomenda PRIMARY KEY (EncomendaID, ProdutoID),
    CONSTRAINT FK_LinhasEncomenda_Encomendas FOREIGN KEY (EncomendaID)
        REFERENCES vendas.Encomendas (EncomendaID),
    CONSTRAINT FK_LinhasEncomenda_Produtos FOREIGN KEY (ProdutoID)
        REFERENCES vendas.Produtos (ProdutoID));


INSERT INTO vendas.Clientes (Nome, NIF, Cidade)
VALUES (N'Pedro', '123123125', N'Viseu'),
       (N'Joana', '123123124', N'Covilhã'),
       (N'Pedro', '123123123' , N'Covilhã');
INSERT INTO vendas.Produtos (Descricao, PrecoUnit, Stock)
VALUES (N'Bananas' , 1.50, 100),
       (N'Maçãs' , 2.20, 500),
       (N'Peras', 1.50 , 100);
