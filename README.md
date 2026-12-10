# O efeito do modelo cearense sobre a alfabetização infantil

Projeto de iniciação científica (Unicamp) que estima o efeito do **modelo cearense**
(ICMS Educacional, Lei estadual 14.023/2007, e PAIC, 2007) sobre a alfabetização
infantil nos municípios do Ceará, usando **diferenças em diferenças (DiD)** com
**pareamento** de municípios de outros estados.

> Título provisório: "O efeito do modelo cearense (ICMS Educacional e PAIC) sobre a
> alfabetização infantil: uma abordagem de diferenças em diferenças".

## Estrutura

```
ic-alfabetizacao/
├── dados/          # dados gerados pelos scripts (não versionados, ver .gitignore)
├── scripts/
│   ├── 01_censo.R        # taxa de alfabetização de 8 a 10 anos por município, 2000 e 2010
│   └── 02_pareamento.R   # pareamento (MatchIt) e DiD com municípios pareados
├── relatorios/
│   ├── 01_censo.qmd      # relatório do script 01 (gera PDF)
│   └── 02_pareamento.qmd # relatório do script 02 (gera PDF)
└── README.md
```

Cada script tem um relatório com o mesmo número, que explica o que foi feito, mostra
tabelas e gráficos e discute os resultados.

## Dados

| Base | Fonte | Uso | Acesso em R |
|---|---|---|---|
| Censo Demográfico 2000 e 2010 (microdados da amostra) | IBGE | Desfecho: % de crianças de 8 a 10 anos que sabem ler e escrever | `censobr` |

Variáveis usadas:

| Informação | 2000 | 2010 |
|---|---|---|
| Sabe ler e escrever (1 = sim) | V0428 | V0627 |
| Idade em anos | V4752 | V6036 |
| Peso amostral | P001 | V0010 |

Os dados não ficam no repositório. Para recriá-los, rode `scripts/01_censo.R`: ele
baixa os microdados (na primeira vez, demora) e salva `dados/alf_2000.rds` e
`dados/alf_2010.rds`.

## Resultados até agora

| Grupo de controle | DiD (pontos percentuais) |
|---|---|
| Todos os outros municípios do Brasil | 15,1 |
| Outros municípios do Nordeste | 6,8 |
| Gêmeos pareados pela taxa de 2000 (sem MG, AP, PE e ES) | 7,4 |

Entre 2000 e 2010, a alfabetização de crianças de 8 a 10 anos nos municípios do Ceará
cresceu cerca de 7 pontos percentuais a mais do que em municípios comparáveis de outros
estados. O valor contra o Brasil todo é inflado pelo efeito teto dos municípios que já
estavam perto de 100% em 2000.

Esses resultados são **descritivos e preliminares**: há só dois períodos, ainda não há
erros-padrão e o pareamento usa apenas a taxa de 2000. Ver as limitações nos relatórios.

## Próximos passos

- [ ] Parear também por população, renda per capita e urbanização em 2000 (Censo)
- [ ] Estimar o DiD por regressão e discutir a inferência com um único estado tratado
- [ ] Usar o Censo Escolar para olhar tendências anuais antes de 2007

## Como reproduzir

1. Abra `ic-alfabetizacao.Rproj` no RStudio.
2. Instale os pacotes (uma vez):
   ```r
   install.packages(c("censobr", "arrow", "dplyr", "here", "MatchIt", "ggplot2", "knitr", "rmarkdown"))
   ```
3. Rode `scripts/01_censo.R` e depois `scripts/02_pareamento.R`.
4. Renderize os relatórios em `relatorios/` (botão **Render**). O PDF precisa de LaTeX:
   rode `quarto install tinytex` no Terminal uma vez.

## Status

Em andamento.
