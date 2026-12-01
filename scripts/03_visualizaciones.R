# Proyecto: Brechas de género CASEN 2024
# Script 03: Visualizaciones

# 1. Cargar paquetes
library(ggplot2)
library(dplyr)
library(tidyr)

# 2. Cargar indicadores consolidados
participacion_nacional <- read.csv(
  "datos/02_datos_consolidados/participacion_nacional.csv"
)

participacion_zona <- read.csv(
  "datos/02_datos_consolidados/participacion_zona.csv"
)

cuidados_zona <- read.csv(
  "datos/02_datos_consolidados/cuidados_zona.csv"
)

tipos_cuidado <- read.csv(
  "datos/02_datos_consolidados/tipos_cuidado.csv"
)

# 3. Gráfico 1: Brecha nacional de participación laboral
# Puntos con intervalos de confianza del 95%

# Preparar datos
datos_g1 <- participacion_nacional %>%
  mutate(
    sexo_grupo = factor(
      sexo_grupo,
      levels = c("Mujeres", "Hombres")
    )
  )

# Calcular brecha nacional
brecha_nacional <- datos_g1 %>%
  summarise(
    brecha = tasa[sexo_grupo == "Hombres"] -
      tasa[sexo_grupo == "Mujeres"]
  ) %>%
  pull(brecha)

# Construir gráfico
grafico_1 <- ggplot(
  datos_g1,
  aes(
    x = tasa,
    y = sexo_grupo,
    color = sexo_grupo
  )
) +

  # Intervalos de confianza del 95%
  geom_errorbar(
    aes(
      xmin = tasa_low,
      xmax = tasa_upp
    ),
    orientation = "y",
    width = 0.12,
    linewidth = 0.9
  ) +

  # Puntos
  geom_point(
    size = 2.5,
    shape = 16
  ) +

  # Etiquetas de porcentajes
  geom_text(
    aes(label = sprintf("%.1f%%", tasa)),
    hjust = -0.4,
    color = "#333333",
    size = 4.5,
    show.legend = FALSE
  ) +

  # Colores del proyecto
  scale_color_manual(
    values = c(
      "Hombres" = "#347CA5",
      "Mujeres" = "#C15C86"
    )
  ) +

  # Eje horizontal
  scale_x_continuous(
    limits = c(0, 85),
    breaks = seq(0, 80, 20),
    labels = function(x) paste0(x, "%"),
    expand = expansion(mult = c(0.01, 0.02))
  ) +

  # Títulos y fuente
  labs(
    title = "La participación laboral masculina supera a la femenina",
    subtitle = paste0(
      "Brecha nacional: ",
      sprintf("%.1f", brecha_nacional),
      " puntos porcentuales"
    ),
    x = "Tasa de participación laboral (%)",
    y = NULL,
    caption = paste(
      "Chile, población de 15 años o más.",
      "Fuente: CASEN 2024. Elaboración propia.",
      "Líneas horizontales: IC del 95%."
    )
  ) +

  # Estilo visual
  theme_minimal(base_size = 13) +

  theme(
    legend.position = "none",

    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),

    panel.grid.major.x = element_line(
      color = "#E5E5E5",
      linewidth = 0.4
    ),

    axis.text.y = element_text(
      size = 12,
      color = "#333333"
    ),

    axis.text.x = element_text(
      size = 11,
      color = "#555555"
    ),

    axis.title.x = element_text(
      size = 12,
      margin = margin(t = 12)
    ),

    plot.title = element_text(
      face = "bold",
      size = 16,
      color = "#000000",
      margin = margin(b = 6)
    ),

    plot.subtitle = element_text(
      face = "plain",
      size = 12,
      color = "#333333",
      margin = margin(b = 12)
    ),

    plot.caption = element_text(
      size = 9,
      color = "#555555",
      hjust = 0,
      margin = margin(t = 12)
    ),

    plot.margin = margin(15, 20, 15, 15)
  )

# Mostrar gráfico 1
print(grafico_1)

# Guardar gráfico 1
ggsave(
  filename = "resultados/01_graficos/grafico_01_participacion_nacional.png",
  plot = grafico_1,
  width = 9,
  height = 3.5,
  dpi = 300,
  bg = "white"
)

# 4. Gráfico 2: Participación laboral por sexo y zona
# Dumbbell plot de brechas de género

# Preparar datos para conectar los puntos
brechas_zona <- participacion_zona %>%
  select(zona, sexo_grupo, tasa) %>%
  tidyr::pivot_wider(
    names_from = sexo_grupo,
    values_from = tasa
  ) %>%
  mutate(
    brecha = Hombres - Mujeres,
    zona = factor(
      zona,
      levels = c("Urbana", "Rural")
    )
  )

# Preparar datos para los puntos
datos_g2 <- participacion_zona %>%
  mutate(
    zona = factor(
      zona,
      levels = c("Urbana", "Rural")
    )
  )

# Construir gráfico
grafico_2 <- ggplot() +

  # Línea que representa la brecha
  geom_segment(
    data = brechas_zona,
    aes(
      x = Mujeres,
      xend = Hombres,
      y = zona,
      yend = zona
    ),
    color = "grey65",
    linewidth = 1.5
  ) +

  # Puntos por sexo
  geom_point(
    data = datos_g2,
    aes(
      x = tasa,
      y = zona,
      color = sexo_grupo
    ),
    size = 4
  ) +

  # Etiquetas de porcentajes
  geom_text(
    data = datos_g2,
    aes(
      x = tasa,
      y = zona,
      label = sprintf("%.1f%%", tasa),
      color = sexo_grupo
    ),
    vjust = 2,
    size = 3.7,
    show.legend = FALSE
  ) +

  # Etiquetas de brechas
  geom_text(
    data = brechas_zona,
    aes(
      x = (Mujeres + Hombres) / 2,
      y = zona,
      label = sprintf("%.1f pp", brecha)
    ),
    vjust = -1.2,
    color = "#333333",
    size = 4
  ) +

  # Colores del proyecto
  scale_color_manual(
    values = c(
      "Hombres" = "#347CA5",
      "Mujeres" = "#C15C86"
    )
  ) +

  # Eje horizontal
  scale_x_continuous(
    limits = c(0, 85),
    breaks = seq(0, 80, 20),
    labels = function(x) paste0(x, "%"),
    expand = expansion(mult = c(0.01, 0.02))
  ) +

  # Títulos y fuente
  labs(
    title = "La brecha de género en participación laboral es mayor en zonas rurales",
    subtitle = "Diferencia entre las tasas de hombres y mujeres, CASEN 2024",
    x = "Tasa de participación laboral (%)",
    y = NULL,
    color = "Sexo",
    caption = paste(
      "Chile, población de 15 años o más.",
      "Fuente: CASEN 2024. Elaboración propia."
    )
  ) +

  # Estilo visual
  theme_minimal(base_size = 13) +

  theme(
    legend.position = "bottom",

    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),

    panel.grid.major.x = element_line(
      color = "#E5E5E5",
      linewidth = 0.4
    ),

    axis.text.y = element_text(
      size = 12,
      color = "#333333"
    ),

    axis.text.x = element_text(
      size = 11,
      color = "#555555"
    ),

    axis.title.x = element_text(
      size = 12,
      margin = margin(t = 12)
    ),

    plot.title = element_text(
      face = "bold",
      size = 16,
      color = "#000000",
      margin = margin(b = 6)
    ),

    plot.subtitle = element_text(
      face = "plain",
      size = 12,
      color = "#333333",
      margin = margin(b = 12)
    ),

    plot.caption = element_text(
      size = 9,
      color = "#555555",
      hjust = 0,
      margin = margin(t = 12)
    ),

    plot.margin = margin(15, 20, 15, 15)
  )

# Mostrar gráfico 2
print(grafico_2)

# Guardar gráfico 2
ggsave(
  filename = "resultados/01_graficos/grafico_02_participacion_urbano_rural.png",
  plot = grafico_2,
  width = 9,
  height = 4,
  dpi = 300,
  bg = "white"
)

# 6. Gráfico 3: Cuidados y quehaceres domésticos
# Razones de inactividad por sexo y zona

# Preparar los datos
datos_g3 <- cuidados_zona %>%
  mutate(
    zona = factor(
      zona,
      levels = c("Urbana", "Rural")
    ),
    sexo_grupo = factor(
      sexo_grupo,
      levels = c("Hombres", "Mujeres")
    )
  )

# Construir gráfico
grafico_3 <- ggplot(
  datos_g3,
  aes(
    x = porcentaje,
    y = zona,
    fill = sexo_grupo
  )
) +

  # Barras horizontales
  geom_col(
    position = position_dodge(width = 0.7),
    width = 0.6
  ) +

  # Intervalos de confianza del 95%
  geom_errorbar(
    aes(
      xmin = porcentaje_low,
      xmax = porcentaje_upp
    ),
    orientation = "y",
    position = position_dodge(width = 0.7),
    width = 0.12,
    linewidth = 0.5,
    color = "#333333"
  ) +

  # Etiquetas de porcentajes
  geom_text(
    aes(
      x = porcentaje_upp + 1,
      label = sprintf("%.1f%%", porcentaje)
    ),
    position = position_dodge(width = 0.7),
    hjust = 0,
    size = 3.8,
    color = "#333333",
    show.legend = FALSE
  ) +

  # Colores del proyecto
  scale_fill_manual(
    values = c(
      "Hombres" = "#347CA5",
      "Mujeres" = "#C15C86"
    )
  ) +

  # Eje horizontal
  scale_x_continuous(
    limits = c(0, 50),
    breaks = seq(0, 50, 10),
    labels = function(x) paste0(x, "%"),
    expand = expansion(mult = c(0.01, 0.02))
  ) +

  # Títulos y fuente
  labs(
    title = "Razones declaradas para no buscar empleo por sexo y zona",
    subtitle = "El cuidado y las tareas domésticas pesan más entre las mujeres rurales.",
    x = "Porcentaje de personas inactivas (%)",
    y = NULL,
    fill = "Sexo",
    caption = paste(
      "Chile, personas inactivas de 15 años o más.",
      "Fuente: CASEN 2024. Elaboración propia.",
      "IC del 95%."
    )
  ) +

  # Estilo visual
  theme_minimal(base_size = 13) +

  theme(
    legend.position = "bottom",

    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),

    panel.grid.major.x = element_line(
      color = "#E5E5E5",
      linewidth = 0.4
    ),

    axis.text.y = element_text(
      size = 12,
      color = "#333333"
    ),

    axis.text.x = element_text(
      size = 11,
      color = "#555555"
    ),

    axis.title.x = element_text(
      size = 12,
      margin = margin(t = 12)
    ),

    plot.title = element_text(
      face = "bold",
      size = 16,
      color = "#000000",
      margin = margin(b = 6)
    ),

    plot.subtitle = element_text(
      face = "plain",
      size = 12,
      color = "#333333",
      margin = margin(b = 12)
    ),

    plot.caption = element_text(
      size = 9,
      color = "#555555",
      hjust = 0,
      margin = margin(t = 12)
    ),

    plot.margin = margin(15, 20, 15, 15)
  )

# Mostrar gráfico 3
print(grafico_3)

# Guardar gráfico 3
ggsave(
  filename = "resultados/01_graficos/grafico_03_cuidados_inactividad.png",
  plot = grafico_3,
  width = 9,
  height = 4.5,
  dpi = 300,
  bg = "white"
)

# 8. Gráfico 4: Razones de las mujeres para no buscar empleo
# Comparación de porcentajes rurales y urbanos

# Preparar los datos
datos_g4 <- tipos_cuidado %>%
  filter(sexo_grupo == "Mujeres") %>%
  pivot_longer(
    cols = c(ninos, mayores, familiares, hogar),
    names_to = "motivo",
    values_to = "porcentaje"
  ) %>%
  mutate(
    # Error estándar correspondiente a cada motivo
    se = case_when(
      motivo == "ninos" ~ ninos_se,
      motivo == "mayores" ~ mayores_se,
      motivo == "familiares" ~ familiares_se,
      motivo == "hogar" ~ hogar_se
    ),

    # Etiquetas de los motivos
    motivo = recode(
      motivo,
      "ninos" = "Cuidado de niños/as",
      "mayores" = "Cuidado de personas mayores",
      "familiares" = "Cuidado de otros familiares",
      "hogar" = "Quehaceres del hogar"
    ),

    # Orden: quehaceres del hogar arriba
    motivo = factor(
      motivo,
      levels = c(
        "Cuidado de otros familiares",
        "Cuidado de personas mayores",
        "Cuidado de niños/as",
        "Quehaceres del hogar"
      )
    ),

    # Mujeres rurales arriba y urbanas abajo
    zona = factor(
      zona,
      levels = c("Urbana", "Rural")
    ),

    # Intervalos de confianza aproximados del 95%
    ic_inferior = pmax(0, porcentaje - 1.96 * se),
    ic_superior = pmin(100, porcentaje + 1.96 * se),

    # Etiquetas con un decimal
    etiqueta = sprintf("%.1f%%", porcentaje)
  )

# Construir gráfico
grafico_4 <- ggplot(
  datos_g4,
  aes(
    x = motivo,
    y = porcentaje,
    fill = zona
  )
) +

  # Barras agrupadas
  geom_col(
    position = position_dodge(width = 0.75),
    width = 0.65
  ) +

  # Intervalos de confianza aproximados del 95%
  geom_errorbar(
    aes(
      ymin = ic_inferior,
      ymax = ic_superior
    ),
    position = position_dodge(width = 0.75),
    width = 0.15,
    linewidth = 0.6,
    color = "#333333"
  ) +

  # Etiquetas fuera de los intervalos
  geom_text(
    aes(
      y = ic_superior + 0.45,
      label = etiqueta
    ),
    position = position_dodge(width = 0.75),
    hjust = 0,
    size = 3.8,
    color = "#333333"
  ) +

  # Barras horizontales
  coord_flip(clip = "off") +

  # Colores del proyecto
  scale_fill_manual(
    values = c(
      "Rural" = "#C15C86",
      "Urbana" = "#347CA5"
    ),
    breaks = c("Rural", "Urbana")
  ) +

  # Escala de porcentajes
  scale_y_continuous(
    limits = c(0, 28),
    breaks = seq(0, 25, 5),
    labels = function(x) paste0(x, "%"),
    expand = expansion(mult = c(0, 0))
  ) +

  # Títulos y fuente
  labs(
    title = "Razones de las mujeres para no buscar empleo, según zona",

    subtitle = paste0(
      "Los quehaceres del hogar presentan la mayor brecha rural-urbana:\n",
      "8,66 puntos porcentuales"
    ),

    x = NULL,
    y = "Porcentaje de mujeres inactivas (%)",
    fill = "Zona",

    caption = paste0(
      "Chile, mujeres inactivas de 15 años o más.\n",
      "Fuente: CASEN 2024. Elaboración propia. IC del 95%."
    )
  ) +

  # Estilo visual unificado
  theme_minimal(base_size = 13) +

  theme(
    legend.position = "bottom",
    legend.title = element_blank(),

    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),

    panel.grid.major.x = element_line(
      color = "#E5E5E5",
      linewidth = 0.4
    ),

    axis.text.y = element_text(
      size = 12,
      color = "#333333"
    ),

    axis.text.x = element_text(
      size = 11,
      color = "#555555"
    ),

    axis.title.x = element_text(
      size = 12,
      margin = margin(t = 12)
    ),

    axis.title.y = element_text(
      size = 12,
      margin = margin(r = 12)
    ),

    plot.title = element_text(
      face = "bold",
      size = 16,
      color = "#000000",
      margin = margin(b = 6)
    ),

    plot.subtitle = element_text(
      face = "plain",
      size = 12,
      color = "#333333",
      lineheight = 1.2,
      margin = margin(b = 12)
    ),

    plot.caption = element_text(
      size = 9,
      color = "#555555",
      hjust = 0,
      lineheight = 1.2,
      margin = margin(t = 12)
    ),

    plot.margin = margin(15, 25, 15, 15)
  )

# Mostrar gráfico 4
print(grafico_4)

# 9. Guardar gráfico 4
ggsave(
  filename = "resultados/01_graficos/grafico_04_diferencias_cuidado.png",
  plot = grafico_4,
  width = 9,
  height = 5.5,
  dpi = 300,
  bg = "white"
)
