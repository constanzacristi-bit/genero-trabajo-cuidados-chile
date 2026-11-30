# 1. Diccionario de datos del proyecto
# Brechas de género, participación laboral y cuidados
# Fuente: CASEN 2024

library(dplyr)
library(tibble)

# 2. Variables originales y derivadas

diccionario_microdatos <- tribble(
  ~variable, ~descripcion, ~origen, ~tipo, ~valores_esperados, ~universo, ~faltantes,

  "sexo",
  "Sexo registrado en CASEN",
  "CASEN 2024",
  "Categórica codificada",
  "1 = Hombre; 2 = Mujer",
  "Personas encuestadas",
  "No esperados en la muestra analítica",

  "edad",
  "Edad en años cumplidos",
  "CASEN 2024",
  "Numérica",
  "Edad igual o superior a 0",
  "Personas encuestadas",
  "No esperados en la muestra analítica",

  "area",
  "Área de residencia",
  "CASEN 2024",
  "Categórica codificada",
  "1 = Urbana; 2 = Rural",
  "Personas encuestadas",
  "No esperados en la muestra analítica",

  "activ",
  "Condición de actividad económica",
  "CASEN 2024",
  "Categórica codificada",
  "1 = Ocupado; 2 = Desocupado; 3 = Inactivo",
  "Personas de 15 años o más",
  "Permitidos fuera del universo",

  "o7",
  "Razón declarada para no buscar empleo",
  "CASEN 2024",
  "Categórica codificada",
  "Códigos del cuestionario CASEN 2024",
  "Personas a quienes corresponde responder o7",
  "Permitidos fuera del universo de la pregunta",

  "expr",
  "Factor de expansión de personas",
  "CASEN 2024",
  "Numérica",
  "Valor positivo",
  "Observaciones del diseño muestral",
  "No esperados en la muestra analítica",

  "varstrat",
  "Identificador del estrato muestral",
  "CASEN 2024",
  "Identificador",
  "Estratos definidos por CASEN",
  "Observaciones del diseño muestral",
  "No esperados en la muestra analítica",

  "varunit",
  "Identificador de unidad primaria de muestreo",
  "CASEN 2024",
  "Identificador",
  "Unidades definidas por CASEN",
  "Observaciones del diseño muestral",
  "No esperados en la muestra analítica",

  "sexo_grupo",
  "Clasificación de sexo para el análisis",
  "Derivada de sexo",
  "Categórica",
  "Hombres; Mujeres",
  "Personas de 15 años o más",
  "No esperados en la muestra analítica",

  "zona",
  "Clasificación territorial para el análisis",
  "Derivada de area",
  "Categórica",
  "Urbana; Rural",
  "Personas de 15 años o más",
  "No esperados en la muestra analítica",

  "participa",
  "Indicador de participación en la fuerza de trabajo",
  "Derivada de edad y activ",
  "Numérica binaria",
  "0 = No participa; 1 = Participa",
  "Personas de 15 años o más",
  "Permitidos fuera del universo",

  "o7_num",
  "Versión numérica de la pregunta o7",
  "Derivada de o7",
  "Numérica categórica",
  "Códigos originales de o7",
  "Personas elegibles para o7",
  "Permitidos fuera del universo",

  "razon_cuidado",
  "Clasificación de razones para no buscar empleo",
  "Derivada de o7_num en 02_indicadores.R",
  "Categórica",
  "Niños/as; Personas mayores; Otros familiares; Quehaceres del hogar; Otras razones",
  "Personas con respuesta válida en o7",
  "Permitidos fuera del universo",

  "motivo_cuidados_hogar",
  "Indicador de cuidados o quehaceres domésticos",
  "Derivada de o7_num en 02_indicadores.R",
  "Numérica binaria",
  "0 = Otra razón; 1 = Cuidado o quehaceres",
  "Personas con respuesta válida en o7",
  "Permitidos fuera del universo",

  "cuidado_ninos",
  "Indicador de cuidado de niños/as",
  "Derivada de o7_num en 02_indicadores.R",
  "Numérica binaria",
  "0 = Otro motivo; 1 = Código o7 igual a 3",
  "Personas con respuesta válida en o7",
  "Permitidos fuera del universo",

  "cuidado_mayores",
  "Indicador de cuidado de personas mayores",
  "Derivada de o7_num en 02_indicadores.R",
  "Numérica binaria",
  "0 = Otro motivo; 1 = Código o7 igual a 4",
  "Personas con respuesta válida en o7",
  "Permitidos fuera del universo",

  "cuidado_familiares",
  "Indicador de cuidado de otros familiares",
  "Derivada de o7_num en 02_indicadores.R",
  "Numérica binaria",
  "0 = Otro motivo; 1 = Código o7 igual a 5",
  "Personas con respuesta válida en o7",
  "Permitidos fuera del universo",

  "quehaceres_hogar",
  "Indicador de quehaceres domésticos",
  "Derivada de o7_num en 02_indicadores.R",
  "Numérica binaria",
  "0 = Otro motivo; 1 = Código o7 igual a 10",
  "Personas con respuesta válida en o7",
  "Permitidos fuera del universo"
) %>%
  mutate(
    archivo = "Microdatos CASEN 2024",
    unidad = "Según variable"
  )

# 3. Documentar los cinco archivos consolidados

carpeta <- "datos/02_datos_consolidados"

archivos <- c(
  "participacion_nacional.csv",
  "participacion_zona.csv",
  "cuidados_zona.csv",
  "tipos_cuidado.csv",
  "brechas_cuidado.csv"
)

# Comprobar que están disponibles
stopifnot(all(
  file.exists(file.path(carpeta, archivos))
))

# Descripciones de columnas de resultados
descripciones <- c(
  sexo_grupo = "Clasificación de sexo",
  zona = "Zona de residencia",
  tasa = "Tasa estimada de participación laboral",
  tasa_low = "Límite inferior del IC del 95% de la tasa",
  tasa_upp = "Límite superior del IC del 95% de la tasa",
  porcentaje = "Porcentaje que declara cuidados o quehaceres como motivo",
  porcentaje_low = "Límite inferior del IC del 95% del porcentaje",
  porcentaje_upp = "Límite superior del IC del 95% del porcentaje",
  ninos = "Porcentaje que declara cuidado de niños/as",
  mayores = "Porcentaje que declara cuidado de personas mayores",
  familiares = "Porcentaje que declara cuidado de otros familiares",
  hogar = "Porcentaje que declara quehaceres del hogar",
  ninos_se = "Error estándar del porcentaje de cuidado de niños/as",
  mayores_se = "Error estándar del porcentaje de cuidado de mayores",
  familiares_se = "Error estándar del porcentaje de cuidado de familiares",
  hogar_se = "Error estándar del porcentaje de quehaceres del hogar",
  razon = "Motivo de cuidado o quehaceres domésticos",
  diferencia = "Diferencia rural menos urbana",
  error_estandar = "Error estándar de la diferencia",
  ic_inferior = "Límite inferior del IC del 95% de la diferencia",
  ic_superior = "Límite superior del IC del 95% de la diferencia"
)

# Función para documentar cada CSV
documentar_csv <- function(nombre_archivo) {

  datos <- read.csv(
    file.path(carpeta, nombre_archivo)
  )

  variables <- names(datos)

  # Evitar columnas sin descripción
  sin_descripcion <- setdiff(
    variables, names(descripciones)
  )

  if (length(sin_descripcion) > 0) {
    stop(
      "Falta describir en ", nombre_archivo, ": ",
      paste(sin_descripcion, collapse = ", ")
    )
  }

  universo <- if (
    nombre_archivo %in% c(
      "participacion_nacional.csv",
      "participacion_zona.csv"
    )
  ) {
    "Personas de 15 años o más"
  } else if (
    nombre_archivo == "brechas_cuidado.csv"
  ) {
    "Mujeres inactivas de 15 años o más"
  } else {
    "Personas inactivas de 15 años o más"
  }

  tibble(
    variable = variables,
    descripcion = unname(descripciones[variables]),
    origen = "Indicador calculado con CASEN 2024",
    tipo = ifelse(
      vapply(datos, is.numeric, logical(1)),
      "Numérica", "Categórica"
    ),
    valores_esperados = case_when(
      variables %in% c("sexo_grupo") ~
        "Hombres; Mujeres",
      variables %in% c("zona") ~
        "Urbana; Rural",
      variables %in% c("razon") ~
        "Cuatro motivos de cuidado y quehaceres",
      variables %in% c(
        "diferencia", "ic_inferior", "ic_superior"
      ) ~ "Diferencia en puntos porcentuales; puede ser negativa",
      variables == "error_estandar" |
        grepl("_se$", variables) ~
        "Número no negativo",
      TRUE ~ "Porcentaje entre 0 y 100"
    ),
    universo = universo,
    faltantes = "No esperados en resultados publicados",
    archivo = nombre_archivo,
    unidad = case_when(
      variables %in% c("sexo_grupo", "zona", "razon") ~
        "Categoría",
      variables == "diferencia" |
        variables == "ic_inferior" |
        variables == "ic_superior" |
        variables == "error_estandar" ~
        "Puntos porcentuales",
      TRUE ~ "Porcentaje o puntos porcentuales (EE)"
    )
  )
}

# 4. Crear diccionario de indicadores
diccionario_indicadores <- bind_rows(
  lapply(archivos, documentar_csv)
)

# 5. Unir ambos diccionarios
diccionario_proyecto <- bind_rows(
  diccionario_microdatos,
  diccionario_indicadores
) %>%
  select(
    archivo, variable, descripcion, origen,
    tipo, unidad, valores_esperados,
    universo, faltantes
  )

# 6. Mostrar el diccionario
print(diccionario_proyecto, n = Inf)
View(diccionario_proyecto)

# 7. Guardar el diccionario del proyecto
write.csv(
  diccionario_proyecto,
  "datos/diccionario_variables.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

cat(
  "\nDiccionario generado con",
  nrow(diccionario_proyecto),
  "registros.\n"
)
