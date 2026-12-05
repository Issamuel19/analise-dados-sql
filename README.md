# Análise de Dados com SQL

Consultas SQL para análise de dados de vendas: seleção, agrupamento por produto e contagem de pedidos por cliente.

## Objetivo
Praticar consultas SQL para extrair informações de uma tabela de vendas.

## Consultas (`queries.sql`)
| Consulta | O que faz |
|---|---|
| Seleção de dados | `SELECT *` em toda a tabela `vendas` |
| Total de vendas por produto | soma de `valor` agrupada por `produto` (`SUM` + `GROUP BY`) |
| Pedidos por cliente | quantidade de linhas por `cliente` (`COUNT(*)` + `GROUP BY`) |

## Estrutura esperada
As consultas partem de uma tabela `vendas` com, pelo menos, as colunas `produto`, `valor` e `cliente`.
O arquivo não cria a tabela nem insere dados.

## Como rodar
As consultas usam SQL padrão e rodam no PostgreSQL. Com um banco que tenha a tabela `vendas`:

```bash
psql -d nome_do_banco -f queries.sql
```

## Tecnologias
- SQL
- PostgreSQL
