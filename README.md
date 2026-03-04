# 🏛️ Engenharia Analítica - Semana 3: Modelagem Dimensional e Visualização

## 📌 Objetivo
Nesta semana, evoluímos a análise para o conceito de **Star Schema (Modelo Estrela)**. O foco foi entender a separação entre eventos (Fatos) e contextos (Dimensões), além de iniciar a comunicação visual de dados com `ggplot2`.

## 🛠️ Tecnologias Utilizadas
- **SQL:** Joins multidimensionais unindo Fatos (`order_items`) com Dimensões (`products`, `sellers`).
- **R (ggplot2):** Construção de gráficos de barras dinâmicos e ordenados.
- **Modelagem de Dados:** Aplicação prática de Normalização para redução de redundância.

---

## 📐 Arquitetura de Dados (Star Schema)
Para esta análise, estruturamos o pensamento nos seguintes domínios:
- **Tabela Fato:** `olist_order_items_dataset` (Onde reside a métrica de `price` e `freight_value`).
- **Tabelas Dimensão:** - `olist_products_dataset` (Contexto do produto).
  - `olist_sellers_dataset` (Contexto geográfico do vendedor).

---

## 📈 Visualização e Insights
Desenvolvemos um dashboard de faturamento geográfico que revelou:
1. **Concentração de Mercado:** O estado de **SP** detém a maior volumetria e faturamento da plataforma.
2. **Gramática dos Gráficos:** Implementação de `reorder()` no R para garantir que o gráfico de barras seja lido intuitivamente do maior para o menor.