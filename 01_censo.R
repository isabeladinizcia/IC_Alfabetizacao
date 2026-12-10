
# ============================================
# 01_censo.R: alfabetização de 8 a 10 anos
# ============================================

library(censobr)  # baixa os microdados do Censo
library(dplyr)    # para filtrar e resumir tabelas

# abre no navegador o dicionário das variáveis de pessoas de 2010
data_dictionary(year = 2010, dataset = "microdata")

# conecta aos microdados de pessoas de 2010
# (na 1ª vez ele BAIXA o arquivo, que é grande: pode levar vários minutos)

# ---- Censo 2010 ----

pop10 <- read_population(
  year = 2010,
  columns = c("code_muni", "abbrev_state", "V0010", "V6036", "V0627")
)

# mostra as 6 primeiras linhas
head(pop10) |> collect()

alf10 <- pop10 |>
  filter(V6036 >= 8, V6036 <= 10) |>              # 1. só crianças de 8 a 10 anos
  mutate(peso_alf = if_else(V0627 == 1, V0010, 0)) |>  # 2. peso só de quem sabe ler (senão, 0)
  group_by(code_muni, abbrev_state) |>            # 3. um grupo para cada município
  summarise(
    taxa_alf = sum(peso_alf) / sum(V0010),        # 4. alfabetizadas ÷ todas as crianças
    n_amostra = n()                               # 5. quantas crianças na amostra
  ) |>
  collect()                                       # 6. traz o resultado para o R

head(alf10)
nrow(alf10)   # quantos municípios?

filter(alf10, abbrev_state == "CE")

saveRDS(alf10, "dados/alf_2010.rds")   # vai para a pasta dados/, que o Git ignora

# ---- Censo 2000 ----
data_dictionary(year = 2000, dataset = "microdata")

pop00 <- read_population(
  year = 2000,
  columns = c("code_muni", "abbrev_state", "P001", "V4752", "V0428")
)

head(pop00) |> collect()

alf00 <- pop00 |>
  filter(V4752 >= 8, V4752 <= 10) |>              # 1. só crianças de 8 a 10 anos
  mutate(peso_alf = if_else(V0428 == 1, P001, 0)) |>  # 2. peso só de quem sabe ler (senão, 0)
  group_by(code_muni, abbrev_state) |>            # 3. um grupo para cada município
  summarise(
    taxa_alf = sum(peso_alf) / sum(P001),        # 4. alfabetizadas ÷ todas as crianças
    n_amostra = n()                               # 5. quantas crianças na amostra
  ) |>
  collect()                                       # 6. traz o resultado para o R

head(alf00)
nrow(alf00)   # quantos municípios?

filter(alf00, abbrev_state == "CE")

# ---- Juntar 2000 e 2010 ----
painel <- inner_join(
  alf00, alf10,
  by = c("code_muni", "abbrev_state"),  # chave: o mesmo município nos dois anos
  suffix = c("_2000", "_2010")          # para distinguir as colunas de cada ano
)

painel <- painel |>
  mutate(
    ceara = abbrev_state == "CE",               # TRUE para municípios do Ceará
    dif   = taxa_alf_2010 - taxa_alf_2000       # quanto cada município melhorou
  )

saveRDS(alf00, "dados/alf_2000.rds")

# média da melhora: Ceará x resto do Brasil
painel |>
  group_by(ceara) |>
  summarise(melhora_media = mean(dif), n = n())


# ---- Comparando o Ceará só com o Nordeste ----

nordeste <- c("MA", "PI", "CE", "RN", "PB", "PE", "AL", "SE", "BA")

painel |>
  filter(abbrev_state %in% nordeste) |>
  group_by(ceara) |>
  summarise(melhora_media = mean(dif), n = n())

