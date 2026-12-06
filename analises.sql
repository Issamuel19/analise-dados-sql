-- Análises sobre a tabela vendas (rode depois de schema.sql e dados.sql).

-- 1. Faturamento por produto, do maior para o menor
SELECT produto, SUM(valor) AS total_vendas
FROM vendas
GROUP BY produto
ORDER BY total_vendas DESC;

-- 2. Pedidos e itens por cliente
--    COUNT(DISTINCT pedido_id) conta pedidos; COUNT(*) conta linhas (itens).
SELECT cliente,
       COUNT(DISTINCT pedido_id) AS total_pedidos,
       COUNT(*)                  AS total_itens
FROM vendas
GROUP BY cliente
ORDER BY total_pedidos DESC, cliente;

-- 3. Ticket médio por pedido
--    Primeiro soma o valor de cada pedido, depois tira a média desses totais.
WITH pedidos AS (
    SELECT pedido_id, SUM(valor) AS total_pedido
    FROM vendas
    GROUP BY pedido_id
)
SELECT ROUND(AVG(total_pedido), 2) AS ticket_medio
FROM pedidos;

-- 4. Os 3 clientes que mais gastaram
SELECT cliente, SUM(valor) AS total_gasto
FROM vendas
GROUP BY cliente
ORDER BY total_gasto DESC, cliente
LIMIT 3;

-- 5. Faturamento por mês
SELECT TO_CHAR(data_venda, 'YYYY-MM') AS mes,
       SUM(valor)                     AS faturamento
FROM vendas
GROUP BY mes
ORDER BY mes;

-- 6. Produtos que faturaram mais de 2.000
--    HAVING filtra depois do agrupamento (WHERE filtra antes).
SELECT produto, SUM(valor) AS total_vendas
FROM vendas
GROUP BY produto
HAVING SUM(valor) > 2000
ORDER BY total_vendas DESC;

-- 7. Faturamento por categoria (JOIN com a tabela produtos)
SELECT p.categoria, SUM(v.valor) AS faturamento
FROM vendas v
JOIN produtos p ON p.nome = v.produto
GROUP BY p.categoria
ORDER BY faturamento DESC;

-- 8. Participação de cada produto no faturamento total (%)
--    SUM(...) OVER () é uma função de janela: soma o total de todas as linhas do resultado.
SELECT produto,
       SUM(valor) AS total_vendas,
       ROUND(100 * SUM(valor) / SUM(SUM(valor)) OVER (), 1) AS percentual
FROM vendas
GROUP BY produto
ORDER BY total_vendas DESC;
