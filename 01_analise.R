# ================================================
# Análise de Padrões de Contato - Suporte ao Cliente
# Fonte: Customer Support on Twitter (Kaggle)
# ================================================

# Instalação e carregamento de pacotes
install.packages("tidyverse")
library(tidyverse)

# ================================================
# 1. CARREGAMENTO DOS DADOS
# ================================================

volume_hora_dia <- read_csv("R/04_volume_hora_dia_filtrado.csv")
volume_mes <- read_csv("R/03_volume_por_mes.csv")

# Visualizar estrutura dos dados
glimpse(volume_hora_dia)
glimpse(volume_mes)

# ================================================
# 2. ANÁLISE DESCRITIVA
# ================================================

# Hora com maior volume de contatos
volume_hora_dia %>%
  group_by(hora) %>%
  summarise(total = sum(total_contatos)) %>%
  arrange(desc(total))

# Dia da semana com maior volume
volume_hora_dia %>%
  group_by(dia_semana) %>%
  summarise(total = sum(total_contatos)) %>%
  arrange(desc(total))

# ================================================
# 3. VISUALIZAÇÕES
# ================================================

# Gráfico 1: Volume por dia da semana
volume_hora_dia %>%
  group_by(dia_semana) %>%
  summarise(total = sum(total_contatos)) %>%
  ggplot(aes(x = dia_semana, y = total, fill = dia_semana)) +
  geom_col() +
  labs(
    title = "Volume de Contatos por Dia da Semana",
    subtitle = "Outubro e Novembro de 2016",
    x = "Dia da Semana",
    y = "Total de Contatos",
    caption = "Fonte: Customer Support on Twitter (Kaggle)"
  ) +
  theme_minimal() +
  theme(legend.position = "none",
        axis.text.x = element_text(angle = 45, hjust = 1))
# Salvar gráfico 1
ggsave("outputs/01_volume_por_dia_semana.png", width = 10, height = 6, dpi = 150)

# Gráfico 2: Volume por hora do dia
volume_hora_dia %>%
  group_by(hora) %>%
  summarise(total = sum(total_contatos)) %>%
  ggplot(aes(x = hora, y = total)) +
  geom_line(color = "#2196F3", size = 1.2) +
  geom_point(color = "#2196F3", size = 2.5) +
  scale_x_continuous(breaks = 0:23) +
  labs(
    title = "Volume de Contatos por Hora do Dia",
    subtitle = "Outubro e Novembro de 2016",
    x = "Hora do Dia",
    y = "Total de Contatos",
    caption = "Fonte: Customer Support on Twitter (Kaggle)"
  ) +
  theme_minimal()

# Salvar gráfico 2
ggsave("outputs/02_volume_por_hora.png", width = 10, height = 6, dpi = 150)

# Gráfico 3: Mapa de calor - hora x dia da semana
volume_hora_dia %>%
  ggplot(aes(x = hora, y = dia_semana, fill = total_contatos)) +
  geom_tile(color = "white") +
  scale_fill_gradient(low = "#E3F2FD", high = "#1565C0",
                      name = "Total de\nContatos") +
  scale_x_continuous(breaks = 0:23) +
  labs(
    title = "Mapa de Calor: Volume de Contatos por Hora e Dia",
    subtitle = "Outubro e Novembro de 2016",
    x = "Hora do Dia",
    y = "Dia da Semana",
    caption = "Fonte: Customer Support on Twitter (Kaggle)"
  ) +
  theme_minimal()

# Salvar gráfico 3
ggsave("outputs/03_mapa_calor.png", width = 12, height = 6, dpi = 150)