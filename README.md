# Customer Support Analysis

## Sobre o projeto
Análise de padrões de volume e contato em suporte ao cliente no Twitter,
com foco em horário, dia da semana e sazonalidade.

O objetivo é identificar padrões que orientem o dimensionamento de equipes
e a priorização de canais de atendimento.

## Pergunta de negócio
Quais são os padrões de volume de contato no suporte ao cliente,
considerando horário, dia da semana e sazonalidade?

## Ferramentas utilizadas
- BigQuery (SQL): limpeza e agregação dos dados
- R / RStudio: análise estatística e visualizações
- GitHub: versionamento e portfólio

## Fonte dos dados
Dataset: Customer Support on Twitter
Disponível em: https://www.kaggle.com/datasets/thoughtvector/customer-support-on-twitter
Período analisado: Outubro e Novembro de 2016
Total de registros: 2.811.774 tweets

## Principais descobertas

### Volume por hora do dia
O volume de contatos atinge o mínimo às 5h da manhã e o pico entre 17h e 18h.
Isso indica que os clientes entram em contato principalmente após o horário comercial.

![Volume por hora](outputs/02_volume_por_hora.png)

### Volume por dia da semana
Quarta e quinta-feira concentram o maior volume de contatos.
O fim de semana tem volume aproximadamente 35% menor que os dias úteis.

![Volume por dia](outputs/01_volume_por_dia_semana.png)

### Mapa de calor: hora x dia
A combinação mais crítica é quarta e quinta entre 15h e 19h,
período que exige maior capacidade de atendimento.

![Mapa de calor](outputs/03_mapa_calor.png)

## Recomendações
- Concentrar mais agentes no turno das 15h às 19h nos dias úteis
- Reduzir escala nos fins de semana e no período das 1h às 7h
- Planejar cobertura reforçada nas quartas e quintas-feiras

## Estrutura do repositório
- `sql/` : queries de exploração e agregação
- `R/` : scripts de análise e dados
- `outputs/` : gráficos exportados

## Status
Concluído
