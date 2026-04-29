CREATE DATABASE IF NOT EXISTS projeto_mlv;
USE projeto_mlv;

-- 2. Criação das Tabelas
CREATE TABLE Cliente (
    id_Cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    telefone VARCHAR(15) NOT NULL
);

CREATE TABLE Produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

CREATE TABLE Pedido (
    id_Pedido INT PRIMARY KEY AUTO_INCREMENT,
    data_Pedido DATE NOT NULL,
    id_Cliente INT,
    FOREIGN KEY (id_Cliente) REFERENCES Cliente(id_Cliente)
);

CREATE TABLE item_pedido (
    id_item INT PRIMARY KEY AUTO_INCREMENT,
    id_Pedido INT,
    id_Produto INT,
    quantidade INT,
    FOREIGN KEY (id_Pedido) REFERENCES Pedido(id_Pedido),
    FOREIGN KEY (id_Produto) REFERENCES Produtos(id_produto)
);

-- 3. Inserção de Dados
INSERT INTO Cliente (nome, email, telefone) VALUES
('Thomatinho', 'thomatinho@gmail.com', '1234-1234'),
('Lushka', 'lushka@gmail.com', '1234-1234'),
('Myler', 'myler@gmail.com', '1234-1234'),
('Dylan', 'dylan@gmail.com', '1234-1234');

INSERT INTO Produtos (nome_produto, preco, estoque) VALUES
('Samsung A10', 3000.00, 3),
('Tv Philips 50 pol', 4500.00, 1),
('Monitor ThinkVision 50 pol', 2500.00, 4),
('Gabinete Hércules', 6000.00, 2);

INSERT INTO Pedido (data_Pedido, id_Cliente) VALUES
('2024-06-15', 1),
('2023-08-10', 2),
('2022-05-05', 3),
('2021-02-19', 4);

INSERT INTO item_pedido (id_Pedido, id_Produto, quantidade) VALUES
(1,1,5), (2,2,5), (3,3,5), (4,4,5);

-- 4. CONSULTA COM JOIN (O que você pediu)
-- Aqui unimos Pedido e Cliente para mostrar o Nome em vez de apenas o ID
SELECT 
    p.id_Pedido AS 'Nº Pedido',
    p.data_Pedido AS 'Data',
    c.nome AS 'Nome do Cliente',
    c.email AS 'E-mail'

FROM Pedido p
INNER JOIN Cliente c ON p.id_Cliente = c.id_Cliente;