# 1. Validación de datos del proyecto final
# CASEN 2024

library(dplyr)
library(tibble)

# 2. Cargar datos preparados
source("scripts/01_preparacion.R")

# Seleccionar población de 15 años o más
datos_validacion <- casen_trabajo %>%
  filter(edad >= 15)

# 3. Función para registrar resultados

validar <- function(condicion) {
  if (isTRUE(condicion)) "OK" else "FALLA"
}

# 4. Validación estructural

estructura <- tibble(
  variable = c("edad", "sexo_grupo", "zona", "participa", "expr"),
  resultado = c(
    validar(is.numeric(datos_validacion$edad)),
    validar(is.character(datos_validacion$sexo_grupo) ||
              is.factor(datos_validacion$sexo_grupo)),
    validar(is.character(datos_validacion$zona) ||
              is.factor(datos_validacion$zona)),
    validar(is.numeric(datos_validacion$participa)),
    validar(is.numeric(datos_validacion$expr))
  )
)

# 5. Validación de contenido

contenido <- tibble(
  variable = c("edad", "sexo_grupo", "zona", "participa", "expr"),
  resultado = c(
    validar(all(!is.na(datos_validacion$edad) &
                  datos_validacion$edad >= 15)),
    validar(all(datos_validacion$sexo_grupo %in%
                  c("Hombres", "Mujeres"))),
    validar(all(datos_validacion$zona %in%
                  c("Urbana", "Rural"))),
    validar(all(datos_validacion$participa %in% c(0, 1))),
    validar(all(!is.na(datos_validacion$expr) &
                  is.finite(datos_validacion$expr) &
                  datos_validacion$expr > 0))
  )
)

# 6. Validación de dominio

dominio <- tibble(
  variable = "activ y participa",
  resultado = validar(
    all(
      !is.na(datos_validacion$activ) &
        (
          (datos_validacion$activ %in% c(1, 2) &
             datos_validacion$participa == 1) |
            (datos_validacion$activ == 3 &
               datos_validacion$participa == 0)
        )
    )
  )
)

# 7. Validación de valores faltantes

faltantes <- tibble(
  variable = c(
    "sexo_grupo", "zona", "participa",
    "edad", "expr", "varstrat", "varunit"
  ),
  resultado = sapply(
    c(
      "sexo_grupo", "zona", "participa",
      "edad", "expr", "varstrat", "varunit"
    ),
    function(v) {
      validar(all(!is.na(datos_validacion[[v]])))
    },
    USE.NAMES = FALSE
  )
)

# 8. Mostrar resultados

cat("\nVALIDACIÓN ESTRUCTURAL\n")
print(estructura)

cat("\nVALIDACIÓN DE CONTENIDO\n")
print(contenido)

cat("\nVALIDACIÓN DE DOMINIO\n")
print(dominio)

cat("\nVALIDACIÓN DE VALORES FALTANTES\n")
print(faltantes)

# 9. Validación de variables de cuidados

# Seleccionar personas inactivas de 15 años o más
datos_inactivos <- datos_validacion %>%
  filter(activ == 3)

# Revisar los valores de la pregunta o7
cat("\nDISTRIBUCIÓN DE RESPUESTAS DE O7\n")
print(table(datos_inactivos$o7, useNA = "ifany"))

# Revisar valores faltantes
cat("\nVALORES FALTANTES EN O7\n")
print(sum(is.na(datos_inactivos$o7)))

# Comprobar la clasificación laboral
cat("\nCOHERENCIA DEL UNIVERSO DE INACTIVOS\n")

validacion_inactivos <- validar(
  all(
    datos_inactivos$edad >= 15 &
      datos_inactivos$activ == 3 &
      datos_inactivos$participa == 0
  )
)

print(validacion_inactivos)

# 10. Validar archivos consolidados del proyecto

archivos <- c(
  "participacion_nacional.csv",
  "participacion_zona.csv",
  "cuidados_zona.csv",
  "tipos_cuidado.csv",
  "brechas_cuidado.csv"
)

rutas <- file.path(
  "datos/02_datos_consolidados",
  archivos
)

validacion_archivos <- tibble(
  archivo = archivos,
  existe = file.exists(rutas)
)

print(validacion_archivos)

# Comprobar que existen todos
validar(all(validacion_archivos$existe))

# 11. Validación de indicadores de participación laboral

# Cargar archivos consolidados
participacion_nacional <- read.csv(
  "datos/02_datos_consolidados/participacion_nacional.csv"
)

participacion_zona <- read.csv(
  "datos/02_datos_consolidados/participacion_zona.csv"
)

# Función para validar tasas e intervalos de confianza
validar_tasas <- function(datos) {
  all(
    !is.na(datos$tasa) &
      !is.na(datos$tasa_low) &
      !is.na(datos$tasa_upp) &
      is.finite(datos$tasa) &
      is.finite(datos$tasa_low) &
      is.finite(datos$tasa_upp) &
      datos$tasa_low >= 0 &
      datos$tasa_low <= datos$tasa &
      datos$tasa <= datos$tasa_upp &
      datos$tasa_upp <= 100
  )
}

# Validar tasas nacionales
cat("\nPARTICIPACIÓN NACIONAL\n")
print(validar(validar_tasas(participacion_nacional)))

# Validar tasas por zona
cat("\nPARTICIPACIÓN POR ZONA\n")
print(validar(validar_tasas(participacion_zona)))

# Comprobar que existen los grupos esperados
cat("\nGRUPOS DE PARTICIPACIÓN\n")

grupos_ok <- (
  nrow(participacion_nacional) == 2 &&
    setequal(
      participacion_nacional$sexo_grupo,
      c("Hombres", "Mujeres")
    ) &&
    nrow(participacion_zona) == 4 &&
    setequal(
      participacion_zona$zona,
      c("Urbana", "Rural")
    ) &&
    setequal(
      participacion_zona$sexo_grupo,
      c("Hombres", "Mujeres")
    ) &&
    !anyDuplicated(
      participacion_zona[c("zona", "sexo_grupo")]
    )
)

print(validar(grupos_ok))

# 12. Validación de indicadores de cuidados

# Cargar archivos consolidados
cuidados_zona <- read.csv(
  "datos/02_datos_consolidados/cuidados_zona.csv"
)

tipos_cuidado <- read.csv(
  "datos/02_datos_consolidados/tipos_cuidado.csv"
)

# A. Validar porcentajes e intervalos del gráfico 3

cuidados_ok <- all(
  !is.na(cuidados_zona$porcentaje) &
    !is.na(cuidados_zona$porcentaje_low) &
    !is.na(cuidados_zona$porcentaje_upp) &
    is.finite(cuidados_zona$porcentaje) &
    is.finite(cuidados_zona$porcentaje_low) &
    is.finite(cuidados_zona$porcentaje_upp) &
    cuidados_zona$porcentaje_low >= 0 &
    cuidados_zona$porcentaje_low <= cuidados_zona$porcentaje &
    cuidados_zona$porcentaje <= cuidados_zona$porcentaje_upp &
    cuidados_zona$porcentaje_upp <= 100
)

cat("\nGRÁFICO 3: PORCENTAJES E INTERVALOS\n")
print(validar(cuidados_ok))

# B. Validar los cuatro grupos del gráfico 3

grupos_cuidado_ok <- (
  nrow(cuidados_zona) == 4 &&
    setequal(cuidados_zona$sexo_grupo,
             c("Hombres", "Mujeres")) &&
    setequal(cuidados_zona$zona,
             c("Urbana", "Rural")) &&
    anyDuplicated(
      cuidados_zona[c("zona", "sexo_grupo")]
    ) == 0
)

cat("\nGRÁFICO 3: GRUPOS DE SEXO Y ZONA\n")
print(validar(grupos_cuidado_ok))

# C. Validar porcentajes del gráfico 4

variables_porcentaje <- c(
  "ninos", "mayores", "familiares", "hogar"
)

valores <- as.matrix(
  tipos_cuidado[variables_porcentaje]
)

porcentajes_ok <- all(
  !is.na(valores) &
    is.finite(valores) &
    valores >= 0 &
    valores <= 100
)

cat("\nGRÁFICO 4: PORCENTAJES POR MOTIVO\n")
print(validar(porcentajes_ok))

# D. Validar errores estándar del gráfico 4

variables_se <- c(
  "ninos_se", "mayores_se",
  "familiares_se", "hogar_se"
)

errores <- as.matrix(
  tipos_cuidado[variables_se]
)

errores_ok <- all(
  !is.na(errores) &
    is.finite(errores) &
    errores >= 0
)

cat("\nGRÁFICO 4: ERRORES ESTÁNDAR\n")
print(validar(errores_ok))

# E. Validar grupos del gráfico 4

grupos_tipos_ok <- (
  nrow(tipos_cuidado) == 4 &&
    setequal(tipos_cuidado$sexo_grupo,
             c("Hombres", "Mujeres")) &&
    setequal(tipos_cuidado$zona,
             c("Urbana", "Rural")) &&
    anyDuplicated(
      tipos_cuidado[c("zona", "sexo_grupo")]
    ) == 0
)

cat("\nGRÁFICO 4: GRUPOS DE SEXO Y ZONA\n")
print(validar(grupos_tipos_ok))

# 13. Validación de brechas rural-urbana

# Cargar archivo de brechas
brechas_cuidado <- read.csv(
  "datos/02_datos_consolidados/brechas_cuidado.csv"
)

# Revisar estructura
names(brechas_cuidado)
print(brechas_cuidado)

# Identificar las columnas de diferencias e IC
columnas_brechas <- c(
  "diferencia",
  "ic_inferior",
  "ic_superior"
)

estructura_brechas_ok <- all(
  columnas_brechas %in% names(brechas_cuidado)
)

cat("\nBRECHAS: ESTRUCTURA\n")
print(validar(estructura_brechas_ok))

# Validar las diferencias y sus intervalos
if (estructura_brechas_ok) {

  brechas_ok <- all(
    !is.na(brechas_cuidado$diferencia) &
      !is.na(brechas_cuidado$ic_inferior) &
      !is.na(brechas_cuidado$ic_superior) &
      is.finite(brechas_cuidado$diferencia) &
      is.finite(brechas_cuidado$ic_inferior) &
      is.finite(brechas_cuidado$ic_superior) &
      brechas_cuidado$ic_inferior <=
      brechas_cuidado$diferencia &
      brechas_cuidado$diferencia <=
      brechas_cuidado$ic_superior
  )

  cat("\nBRECHAS: DIFERENCIAS E INTERVALOS\n")
  print(validar(brechas_ok))

} else {
  brechas_ok <- FALSE
  cat("\nBRECHAS: DIFERENCIAS E INTERVALOS\n")
  print("FALLA: revisar nombres de columnas")
}

# 14. Resumen de validación de indicadores

resumen_validacion <- tibble(
  control = c(
    "Participación nacional",
    "Participación por zona",
    "Grupos de participación",
    "Cuidados por sexo y zona",
    "Grupos de cuidados",
    "Porcentajes por motivo",
    "Errores estándar de cuidados",
    "Grupos por tipo de cuidado",
    "Estructura de brechas",
    "Diferencias e intervalos de brechas"
  ),

  resultado = c(
    validar(validar_tasas(participacion_nacional)),
    validar(validar_tasas(participacion_zona)),
    validar(grupos_ok),
    validar(cuidados_ok),
    validar(grupos_cuidado_ok),
    validar(porcentajes_ok),
    validar(errores_ok),
    validar(grupos_tipos_ok),
    validar(estructura_brechas_ok),
    validar(brechas_ok)
  )
)

print(resumen_validacion)

# Guardar resultados
write.csv(
  resumen_validacion,
  "resultados/validacion_calidad.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

# 15. Integrar validaciones de microdatos e indicadores

# Reunir controles de microdatos
resumen_microdatos <- bind_rows(
  estructura %>% mutate(tipo = "Estructural"),
  contenido %>% mutate(tipo = "Contenido"),
  dominio %>% mutate(tipo = "Dominio"),
  faltantes %>% mutate(tipo = "Valores faltantes")
) %>%
  mutate(
    control = paste(tipo, variable)
  ) %>%
  select(control, resultado)

# Unir con los indicadores consolidados
resumen_completo <- bind_rows(
  resumen_microdatos,
  resumen_validacion
)

# Mostrar resultados
print(resumen_completo, n = Inf)

# Guardar el registro completo
write.csv(
  resumen_completo,
  "resultados/validacion_calidad.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

# Comprobar resultado general
table(resumen_completo$resultado)

