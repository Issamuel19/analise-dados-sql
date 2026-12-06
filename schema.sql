-- Estrutura das tabelas usadas pelas consultas.
-- Atenção: apaga e recria as tabelas, então rode só em um banco de testes.

DROP TABLE IF EXISTS vendas;
DROP TABLE IF EXISTS produtos;

CREATE TABLE produtos (
    nome      VARCHAR(100) PRIMARY KEY,
    categoria VARCHAR(50)  NOT NULL
);

-- Cada linha é um item vendido. Um pedido pode ter vários itens (mesmo pedido_id).
CREATE TABLE vendas (
    id         SERIAL        PRIMARY KEY,
    pedido_id  INTEGER       NOT NULL,
    data_venda DATE          NOT NULL,
    cliente    VARCHAR(100)  NOT NULL,
    produto    VARCHAR(100)  NOT NULL REFERENCES produtos (nome),
    valor      NUMERIC(10,2) NOT NULL CHECK (valor >= 0)
);
