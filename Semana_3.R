library(tidyverse)
library(DBI)
library(RSQLite)

# Criando a conexão com o seu caminho específico
con <- dbConnect(RSQLite::SQLite(), "./data/olist.db")


# 1. Pegando os dados da nossa query acima
df_vendas_estado <- dbGetQuery(con, "
  SELECT v.seller_state, SUM(i.price) as faturamento
  FROM olist_order_items_dataset i
  JOIN olist_sellers_dataset v ON i.seller_id = v.seller_id
  GROUP BY v.seller_state
")

# 2. Criando o gráfico de impacto
ggplot(df_vendas_estado, aes(x = reorder(seller_state, -faturamento), y = faturamento)) +
  geom_col(fill = "darkblue") +
  theme_minimal() +
  labs(title = "Faturamento por Estado do Vendedor",
       x = "Estado",
       y = "Receita Total (R$)")
