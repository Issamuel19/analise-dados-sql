# Análise de Dados com SQL

Consultas SQL para análise de dados de vendas: seleção, agrupamento por produto e contagem de pedidos por cliente.

## Objetivo
Praticar consultas SQL para extrair informações de uma tabela de vendas, das mais simples (`SELECT`, `SUM`, `COUNT`)
até `HAVING`, `JOIN`, CTE (`WITH`) e função de janela.

## Arquivos
| Arquivo | O que tem |
|---|---|
| `schema.sql` | cria as tabelas `produtos` e `vendas` (apaga e recria: use um banco de testes) |
| `dados.sql` | dados **fictícios**: 6 produtos e 20 itens vendidos em 15 pedidos, de janeiro a junho de 2026 |
| `queries.sql` | as 3 consultas iniciais: seleção, total por produto e contagem por cliente |
| `analises.sql` | 8 análises, descritas abaixo |

### Tabelas
- `produtos (nome, categoria)`
- `vendas (id, pedido_id, data_venda, cliente, produto, valor)`: cada linha é um **item** vendido. Um pedido pode ter vários itens com o mesmo `pedido_id`.

### Análises (`analises.sql`)
| # | Pergunta | Recursos de SQL |
|---|---|---|
| 1 | Quanto cada produto faturou, do maior para o menor? | `SUM`, `GROUP BY`, `ORDER BY` |
| 2 | Quantos pedidos e quantos itens cada cliente fez? | `COUNT(DISTINCT)` x `COUNT(*)` |
| 3 | Qual o ticket médio por pedido? | CTE (`WITH`), `AVG`, `ROUND` |
| 4 | Quais os 3 clientes que mais gastaram? | `ORDER BY`, `LIMIT` |
| 5 | Quanto foi faturado em cada mês? | `TO_CHAR` em datas |
| 6 | Quais produtos faturaram mais de 2.000? | `HAVING` |
| 7 | Quanto cada categoria faturou? | `JOIN` |
| 8 | Qual a participação (%) de cada produto no total? | função de janela (`SUM(...) OVER ()`) |

## Como rodar
Precisa do PostgreSQL. Crie um banco de testes e rode os arquivos em ordem:

```bash
createdb vendas_teste
psql -d vendas_teste -f schema.sql -f dados.sql -f queries.sql -f analises.sql
```

## Exemplos de resultado (com os dados fictícios)
**Faturamento por categoria (análise 7)**

| categoria | faturamento |
|---|---|
| Informática | 15100.00 |
| Escritório | 4100.00 |

**Participação de cada produto (análise 8)**

| produto | total_vendas | percentual |
|---|---|---|
| Notebook | 10500.00 | 54.7 |
| Monitor | 3600.00 | 18.8 |
| Cadeira | 2700.00 | 14.1 |
| Mesa | 1400.00 | 7.3 |
| Teclado | 600.00 | 3.1 |
| Mouse | 400.00 | 2.1 |

### Itens x pedidos
A 3ª consulta de `queries.sql` usa `COUNT(*)`, que conta **linhas**. Como cada linha é um item, ela mostra quantos itens
cada cliente comprou. Para contar **pedidos**, a análise 2 usa `COUNT(DISTINCT pedido_id)`:

| cliente | total_pedidos | total_itens |
|---|---|---|
| Ana | 4 | 5 |
| Bruno | 3 | 3 |
| Carla | 3 | 4 |
| Elisa | 3 | 4 |
| Diego | 2 | 4 |

Diego fez 2 pedidos, mas um deles tinha 3 itens. Por isso `COUNT(*)` mostra 4.

## Tecnologias
- SQL
- PostgreSQL
