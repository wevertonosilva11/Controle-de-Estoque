
CREATE DATABASE ESTOQUEDB;
GO

USE ESTOQUEDB;
GO

CREATE TABLE Fornecedores (
id_fornecedor INT NOT NULL IDENTITY(1,1),
razao_social VARCHAR(100) NOT NULL,
cnpj VARCHAR(18) NOT NULL,
email VARCHAR(100) NOT NULL,
telefone VARCHAR(20),

CONSTRAINT PK_Fornecedores
PRIMARY KEY (id_fornecedor),

CONSTRAINT UQ_Fornecedores_CNPJ
UNIQUE (cnpj),

CONSTRAINT UQ_Fornecedores_Email
UNIQUE (email)

);

CREATE TABLE Categorias (
id_categoria INT NOT NULL IDENTITY(1,1),
nome_categoria VARCHAR(100) NOT NULL,

CONSTRAINT PK_Categorias
PRIMARY KEY (id_categoria),

CONSTRAINT UQ_Categorias_Nome
UNIQUE (nome_categoria)

);

CREATE TABLE Produtos (
id_produto INT NOT NULL IDENTITY(1,1),
nome_produto VARCHAR(100) NOT NULL,
codigo_barras VARCHAR(50) NOT NULL,
preco DECIMAL(10,2) NOT NULL,
quantidade_estoque INT NOT NULL,
id_categoria INT NOT NULL,
id_fornecedor INT NOT NULL,

CONSTRAINT PK_Produtos
PRIMARY KEY (id_produto),

CONSTRAINT UQ_Produtos_CodigoBarras
UNIQUE (codigo_barras),

CONSTRAINT FK_Produtos_Categorias
FOREIGN KEY (id_categoria)
REFERENCES Categorias(id_categoria),

CONSTRAINT FK_Produtos_Fornecedores
FOREIGN KEY (id_fornecedor)
REFERENCES Fornecedores(id_fornecedor)

);

CREATE TABLE Funcionarios (
id_funcionario INT NOT NULL IDENTITY(1,1),
nome VARCHAR(100) NOT NULL,
cpf VARCHAR(14) NOT NULL,
email VARCHAR(100) NOT NULL,

CONSTRAINT PK_Funcionarios
PRIMARY KEY (id_funcionario),

CONSTRAINT UQ_Funcionarios_CPF
UNIQUE (cpf),

CONSTRAINT UQ_Funcionarios_Email
UNIQUE (email)

);

CREATE TABLE Movimentacoes (
id_movimentacao INT NOT NULL IDENTITY(1,1),
id_produto INT NOT NULL,
id_funcionario INT NOT NULL,
tipo_movimentacao VARCHAR(10) NOT NULL,
quantidade INT NOT NULL,
data_movimentacao DATE NOT NULL,

CONSTRAINT PK_Movimentacoes
PRIMARY KEY (id_movimentacao),

CONSTRAINT FK_Movimentacoes_Produtos
FOREIGN KEY (id_produto)
REFERENCES Produtos(id_produto),

CONSTRAINT FK_Movimentacoes_Funcionarios
FOREIGN KEY (id_funcionario)
REFERENCES Funcionarios(id_funcionario),

CONSTRAINT CK_Movimentacoes_Tipo
CHECK (tipo_movimentacao IN ('ENTRADA', 'SAIDA'))

);

CREATE TABLE PedidosCompra (
id_pedido INT NOT NULL IDENTITY(1,1),
id_fornecedor INT NOT NULL,
data_pedido DATE NOT NULL,
valor_total DECIMAL(10,2) NOT NULL,

CONSTRAINT PK_PedidosCompra
PRIMARY KEY (id_pedido),

CONSTRAINT FK_PedidosCompra_Fornecedores
FOREIGN KEY (id_fornecedor)
REFERENCES Fornecedores(id_fornecedor),

CONSTRAINT CK_PedidosCompra_Valor
CHECK (valor_total > 0)

);

CREATE TABLE ItensPedido (
id_item INT NOT NULL IDENTITY(1,1),
id_pedido INT NOT NULL,
id_produto INT NOT NULL,
quantidade INT NOT NULL,
valor_unitario DECIMAL(10,2) NOT NULL,

CONSTRAINT PK_ItensPedido
PRIMARY KEY (id_item),

CONSTRAINT FK_ItensPedido_Pedidos
FOREIGN KEY (id_pedido)
REFERENCES PedidosCompra(id_pedido),

CONSTRAINT FK_ItensPedido_Produtos
FOREIGN KEY (id_produto)
REFERENCES Produtos(id_produto),

CONSTRAINT CK_ItensPedido_Quantidade
CHECK (quantidade > 0)

);

INSERT INTO Fornecedores (razao_social, cnpj, email, telefone)
VALUES
('Tech Distribuidora Ltda', '11.111.111/0001-11', 'contato@tech.com', '68999991111'),
('Alfa Suprimentos Ltda', '22.222.222/0001-22', 'vendas@alfa.com', '68999992222'),
('Global Comercio SA', '33.333.333/0001-33', 'atendimento@global.com', '68999993333');

INSERT INTO Categorias (nome_categoria)
VALUES
('Informatica'),
('Perifericos'),
('Escritorio'),
('Eletronicos');

INSERT INTO Produtos
(nome_produto, codigo_barras, preco, quantidade_estoque, id_categoria, id_fornecedor)
VALUES
('Notebook Dell', '789100000001', 3500.00, 15, 1, 1),
('Mouse Gamer', '789100000002', 120.00, 50, 2, 1),
('Teclado Mecanico', '789100000003', 250.00, 35, 2, 2),
('Monitor 24 Polegadas', '789100000004', 950.00, 20, 4, 2),
('Impressora Multifuncional', '789100000005', 800.00, 10, 4, 3),
('Cadeira Escritorio', '789100000006', 600.00, 12, 3, 3),
('Webcam Full HD', '789100000007', 180.00, 25, 1, 1),
('Headset USB', '789100000008', 220.00, 40, 2, 2);

INSERT INTO Funcionarios (nome, cpf, email)
VALUES
('Carlos Silva', '111.111.111-11', 'carlos@empresa.com'),
('Mariana Souza', '222.222.222-22', 'mariana@empresa.com'),
('Pedro Lima', '333.333.333-33', 'pedro@empresa.com');

INSERT INTO Movimentacoes
(id_produto, id_funcionario, tipo_movimentacao, quantidade, data_movimentacao)
VALUES
(1, 1, 'ENTRADA', 5, '2025-05-01'),
(2, 2, 'SAIDA', 3, '2025-05-02'),
(3, 1, 'ENTRADA', 10, '2025-05-03'),
(4, 3, 'SAIDA', 2, '2025-05-04'),
(5, 2, 'ENTRADA', 4, '2025-05-05'),
(6, 1, 'SAIDA', 1, '2025-05-06'),
(7, 3, 'ENTRADA', 8, '2025-05-07'),
(8, 2, 'SAIDA', 5, '2025-05-08'),
(1, 1, 'SAIDA', 2, '2025-05-09'),
(3, 3, 'ENTRADA', 6, '2025-05-10');

SELECT * FROM Fornecedores;
SELECT * FROM Categorias;
SELECT * FROM Produtos;
SELECT * FROM Funcionarios;
SELECT * FROM Movimentacoes;