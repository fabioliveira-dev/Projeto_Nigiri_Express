# # PROJETO NIGIRI EXPRESS - FASE 1: PREPARAÇÃO ---------------------------

# 1. Carregando a base de dados bruta.
# A função read.csv() lê arquivos separados por vírgula.

df_vendas <- read.csv("vendas_brutas.csv")

# A Função head() pega as 6 primeiras linhas da Tabela e mostra direto no console.
# Serve como amostra da tabela
head(df_vendas)

# A Função str() analiza e mostra a estrutura e tipos de dados.
str(df_vendas)

# dplyr é o canivete suiço para ETL.
# Usamos library() para chamar somente quando usar, economizando memoria.
library(dplyr)

# # FASE 2: TRANSFORMACÃO (ETL) -------------------------------------------

# Regra de Ouro: Criar uma tabela nova (df_vendas_limpo) para preservar a bruta.
# O Pipe (|>) funciona como a esteira de montagem: "E então faça isso..."
# filter() serve como uma peneira.
# ! = "NÂO" e is.na() Pergunta ao R, "Isso é vazio... ?"
df_vendas_limpo <- df_vendas |>
  mutate(data_venda = as.Date(data_venda)) |>
  filter(!is.na(quantidade)) |>
  # ifelse() = (PERGUNTA, SE_VERDADE, SE_FALSO)
  # == significa uma pergunta de "É igual a?"
  mutate(custo_insumo = ifelse(custo_insumo == 120, 12, custo_insumo)) |>
  # Tratamos todas inconssistencias nos dados.
  filter(!is.na(tempo_entrega_min))|> 
  # Criamos novas tabelas e calculamos alguns valores
  mutate(custo_total = custo_insumo * quantidade, faturamento_total = valor_venda * quantidade, lucro_bruto = faturamento_total - custo_total)

str(df_vendas_limpo)
df_vendas_limpo

# # FASE 3: ANÁLISE EXPLORATÓRIA (FECHAMENTO DE CAIXA) --------------------

# summarise() serve para "espremer" a tabela e gerar um relatório resumo.
# sum() faz a soma total da coluna.
resumo_caixa <- df_vendas_limpo |>
  summarise(
    faturamento_geral = sum(faturamento_total),
    lucro_geral = sum(lucro_bruto)
  )

# Mostrando o resultado no console
resumo_caixa

# group_by() separa os dados em "montinhos" baseados em uma coluna (ex: item)
# summarise() vai fazer as somas para CADA montinho separadamente.
desempenho_pratos <- df_vendas_limpo |>
  group_by(item) |>
  summarise(
    total_vendido = sum(quantidade),
    lucro_bruto_prato = sum(lucro_bruto)
  )

# Mostrando o resultado no console
desempenho_pratos
