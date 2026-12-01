# Governança de CAPEX Industrial — Modelagem Relacional & SQL Analítico

Projeto de estruturação de banco de dados relacional (SQLite) e consultas analíticas voltadas para **Procurement Analytics**, **Strategic Sourcing** e **Governança de CAPEX** em um projeto real de implantação industrial (dados financeiros e fornecedores devidamente anonimizados).

---

## Objetivo de Negócio

Substituir controles pulverizados em planilhas por uma base relacional íntegra, capaz de responder rapidamente a perguntas críticas da diretoria e do time de Compras:
- Onde está concentrado o orçamento (Curva ABC)?
- Quais categorias apresentam os maiores gargalos de prazo (*Lead Time*)?
- Qual o avanço físico vs. financeiro da aquisição dos ativos?
- Quais itens críticos ainda estão pendentes de entrega?

---

## Arquitetura do Banco de Dados (Diagrama ER)

O banco foi modelado em esquema relacional (Tabela Fato + Dimensões) com **407 ativos**, distribuídos em **7 categorias macro** e **31 subcategorias**, além de **4 Views executivas** pré-estruturadas para consumo rápido em dashboards e relatórios.

![Diagrama ER - CAPEX Industrial](queries_analiticas_capex.png)

### Estrutura das Tabelas
- **Fato:** `fato_ativos_capex` (quantidades, valores unitários/totais, lead time, status, criticidade e Curva ABC).
- **Dimensões:** `dim_categorias_macro`, `dim_subcategorias`, `dim_fornecedores`, `dim_grupos`, `dim_unidades`.
- **Views Executivas:** `vw_resumo_capex_macro`, `vw_status_execucao`, `vw_ranking_fornecedores`, `vw_itens_criticos_pendentes`.

---

## Principais Insights & Queries Analíticas

### 1. Curva ABC com Participação Acumulada (CTE + Window Function)
Análise de concentração orçamentária utilizando `WITH` (CTE) e `SUM() OVER()` para priorização de negociações estratégicas:

- **Classe A:** apenas **21 itens** concentram **69% de todo o orçamento** (R$ 4,33 Mi).
- **Classes A + B:** **46 itens** representam **87,95% do CAPEX total**, direcionando o foco de *Strategic Sourcing* onde o impacto financeiro é real, em vez de pulverizar esforço nos 361 itens da Classe C.

```sql
WITH base_abc AS (
    SELECT
        curva_abc,
        COUNT(id_ativo) AS qtd_itens,
        ROUND(SUM(valor_total), 2) AS valor_total,
        ROUND(100.0 * SUM(valor_total) / (SELECT SUM(valor_total) FROM fato_ativos_capex), 2) AS pct_valor
    FROM fato_ativos_capex
    GROUP BY curva_abc
)
SELECT
    curva_abc,
    qtd_itens,
    valor_total,
    pct_valor,
    ROUND(SUM(pct_valor) OVER (ORDER BY curva_abc), 2) AS pct_acumulado
FROM base_abc
ORDER BY curva_abc;
