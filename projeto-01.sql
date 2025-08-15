CREATE DATABASE loja;
USE loja;

CREATE TABLE vendedor (
    id_vendedor INT PRIMARY KEY AUTO_INCREMENT,
    cod_vendedor INT UNIQUE NOT NULL,
    nome VARCHAR(50) NOT NULL,
    data_contratacao DATE NOT NULL,
    criado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    editado TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO vendedor (cod_vendedor, nome, data_contratacao) VALUES
(210, 'Riley Rage', '2025-06-25'),
(666, 'Lauren Cat', '2025-06-25'),
(340, 'Abela Danger', '2025-06-25'),
(180, 'Jordi El Niño', '2025-06-25');

CREATE TABLE produto (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    cod_produto INT NOT NULL UNIQUE,
    produto VARCHAR(50) NOT NULL,
    valor DECIMAL(6,2),
    criado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    editado TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO produto (cod_produto, produto, valor) VALUES
(92382, 'Bicicleta - BMX(ADULTO)', 732.99),
(2312, 'Shampoo - seda', 11.99),
(64534, 'Chinelo Havainas', 35.00),
(19202920, 'Arroz - Blue vale(5k)', 40.00),
(990049, 'Sazon Arroz', 4.90),
(1254326, 'Camiseta sem estampa', 99.99);

CREATE TABLE venda (
    id_venda INT PRIMARY KEY AUTO_INCREMENT,
    cod_venda INT NOT NULL,
    cod_produto INT NOT NULL,
    cod_vendedor INT NOT NULL,
    data_venda DATE NOT NULL,
    criado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    editado TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (cod_produto) REFERENCES produto(cod_produto),
    FOREIGN KEY (cod_vendedor) REFERENCES vendedor(cod_vendedor)
);

INSERT INTO venda (cod_venda, cod_produto, cod_vendedor, data_venda) VALUES
(7682, 64534, 666, '2025-03-04'),
(93029, 19202920, 340, '2025-03-04'),
(533, 990049, 180, '2024-12-05'),
(34323, 19202920, 210, '2023-03-04'),
(3424, 64534, 666, '2024-03-03'),
(93749, 2312, 210, '2024-02-20');



SELECT 
    vendedor.nome,
    COUNT(*) AS total_vendas
FROM 
    venda
JOIN 
    vendedor ON venda.cod_vendedor = vendedor.cod_vendedor
GROUP BY 
    vendedor.nome
ORDER BY 
    total_vendas DESC;
