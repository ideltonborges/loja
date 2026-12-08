CREATE DATABASE IF NOT EXISTS loja;

USE loja;

CREATE TABLE produto (
    id        BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome      VARCHAR(100)  NOT NULL,
    descricao VARCHAR(255)  NOT NULL,
    preco     DECIMAL(10,2) NOT NULL
);

CREATE TABLE usuario (
    id    BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome  VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL,
    senha VARCHAR(100) NOT NULL
);

INSERT INTO produto (id, nome, descricao, preco) VALUES (1, 'Notebook', 'Notebook de alta performance com processador rápido e tela full HD.', 3500.00);
INSERT INTO produto (id, nome, descricao, preco) VALUES (2, 'Mouse', 'Mouse óptico ergonômico e sem fio.', 80.00);
INSERT INTO produto (id, nome, descricao, preco) VALUES (3, 'Teclado Mecânico', 'Teclado mecânico RGB com switches de alta durabilidade.', 250.00);
INSERT INTO produto (id, nome, descricao, preco) VALUES (4, 'Monitor', 'Monitor ultrawide de 29 polegadas com painel IPS.', 1200.00);
INSERT INTO produto (id, nome, descricao, preco) VALUES (5, 'Headset', 'Headset surround 7.1 com isolamento acústico.', 180.00);

INSERT INTO usuario (id, nome, email, senha) VALUES (1, 'Carlos Lima', 'carlos@email.com', '123456');
INSERT INTO usuario (id, nome, email, senha) VALUES (2, 'Ana Beatriz Santos', 'ana@email.com', '123456');
