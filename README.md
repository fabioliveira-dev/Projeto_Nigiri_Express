# 🍣 Projeto Nigiri Express: Pipeline de ETL e Análise de Vendas

Este é o meu projeto fundacional de Análise de Dados utilizando **R**, focado em resolver problemas reais de uma operação de restaurante japonês. O objetivo principal foi construir um pipeline completo de ETL (Extração, Transformação e Carga), realizar Engenharia de Atributos e gerar insights financeiros (EDA).

## 🛠️ Tecnologias e Ferramentas
* **Linguagem:** R
* **Pacotes:** `dplyr` (Saneamento, manipulação e agrupamento de dados)
* **Versionamento:** Git e GitHub

## ⚙️ Arquitetura do Projeto

O script principal (`01_Limpeza_dados.R`) está dividido em três fases lógicas:

1. **Fase 1: Preparação e Extração**
   * Carregamento da base de dados bruta (`vendas_brutas.csv`).
   * Inspeção de tipos de dados (`str`, `head`).

2. **Fase 2: Transformação (Pipeline ETL) e Engenharia de Atributos**
   * **Tipagem:** Conversão de strings de data para o formato nativo `Date`.
   * **Tratamento de Nulos (NAs):** Filtragem de registros incompletos que comprometeriam as métricas financeiras.
   * **Tratamento de Outliers:** Identificação e correção condicional de erros de digitação sistêmicos (ex: custos imputados incorretamente) utilizando `ifelse`.
   * **Feature Engineering:** Criação de colunas financeiras (Custo Total, Faturamento Total e Lucro Bruto) a partir dos dados unitários e volumes de venda.

3. **Fase 3: Análise Exploratória (EDA)**
   * **Fechamento de Caixa:** Agregação de dados para cálculo de faturamento geral e lucro líquido da operação.
   * **Desempenho de Produtos:** Agrupamento e análise de volume de vendas cruzado com margem de lucro por prato, revelando os itens de maior rentabilidade versus os de maior giro.

## 👨‍💻 Autor

**Fabio de Oliveira**  
*Graduando em Análise e Desenvolvimento de Sistemas (ADS)*  
* Em transição de carreira (Gastronomia/Sushiman ➡️ Engenharia e Ciência de Dados)
* LinkedIn: [fabioliveira87](https://www.linkedin.com/in/fabioliveira87)
* Email: fabioliveira.dev@gmail.com