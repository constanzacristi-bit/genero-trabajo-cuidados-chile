# Brechas de género en la participación laboral y las responsabilidades de cuidado: diferencias entre zonas urbanas y rurales de Chile.
Las brechas de género en la participación laboral constituyen un desafío crucial para la equidad económica en Chile. Si bien la evidencia nacional muestra que la distribución desigual del trabajo no remunerado y de cuidados restringe la inserción laboral de las mujeres, los promedios nacionales pueden ocultar diferencias importantes entre zonas urbanas y rurales del país.  ¿Qué ocurre cuándo comparamos estas diferencias territoriales?  ¿Se mantienen las mismas brechas? 

Este proyecto es una exploración inicial de los datos de la Encuesta de Caracterización Socioeconómica Nacional (CASEN) 2024, con el propósito de profundizar en cómo estas brechas se manifiestan en distintos contextos territoriales y examinar la importancia de las responsabilidades de cuidado y los quehaceres domésticos entre las razones declaradas para no buscar empleo. 
## Pregunta principal
¿Cómo varía la brecha de género en la participación laboral entre zonas urbanas y rurales de Chile, y qué importancia tienen las responsabilidades de cuidado entre las razones declaradas para no buscar empleo?
## Preguntas exploratorias
1.	¿Qué revelan los promedios nacionales sobre las brechas de género en la participación laboral?
2.	¿Cómo varían estas brechas entre zonas urbanas y rurales?
3.	¿Existen diferencias de género y territoriales en las razones declaradas para no buscar empleo?
4.	¿Qué importancia tienen las responsabilidades de cuidado y los quehaceres domésticos entre estas razones?
## Resultados y visualizaciones

1. La brecha nacional en la participación laboral
En Chile, la participación laboral masculina alcanza el 73,1%, mientras que la femenina llega al 53,5%, lo que representa una diferencia de 19,6 puntos porcentuales.

A partir de este resultado, se establece una base para el análisis. Aunque la brecha nacional es amplia, su magnitud no necesariamente es homogénea entre territorios.

2. La brecha de género es mayor en las zonas rurales
Al incorporar en el análisis la dimensión territorial, se puede observar una brecha de 28,3 puntos porcentuales en la participación laboral en zonas rurales, en comparación con un 18,7 en zonas urbanas.

Estos resultados muestran que los promedios nacionales ocultan diferencias de participación laboral entre territorios rurales y urbanos.  Las mujeres que viven en territorios rurales tienen una tasa de participación laboral del 38,7%, lo que es inferior al 55,3% que se puede observar en mujeres que viven en territorios urbanos.

3. Cuidados y quehaceres domésticos entre las razones para no buscar empleo
Al examinar los motivos declarados para no buscar empleo, también surgen diferencias importantes.  Entre las mujeres inactivas de 15 años o más, el 40,6% en zonas rurales atribuye a las responsabilidades de cuidado o quehaceres domésticos la razón principal para estar fuera del mercado laboral, en comparación con el 32,4% de mujeres que viven en zonas urbanas.  Entre los hombres inactivos, en cambio, estas cifras caen al 5,0% en zonas rurales y al 3,5% en zonas urbanas.

Por lo tanto, se observan diferencias relevantes por sexo y por territorio en las razones declaradas para no buscar empleo. 

4. ¿Qué responsabilidades presentan las mayores diferencias territoriales?
Al examinar los motivos indicados por las mujeres inactivas, se aprecia que la brecha entre zonas rurales y urbanas no es homogénea. La mayor divergencia se registra en las tareas del hogar, cuya importancia relativa es 8,66 puntos porcentuales más alta entre las mujeres rurales inactivas.  En el cuidado de niños y niñas, la brecha es de −1,82 puntos porcentuales, evidenciando una mayor prevalencia en las zonas urbanas.  Respecto al cuidado de personas adultas mayores, las diferencias vuelven a inclinarse hacia las zonas rurales, con +0,95 puntos porcentuales.  Al estudiar el cuidado de otros familiares, se observa una diferencia de +0,37 puntos porcentuales, que no resulta estadísticamente significativa, ya que su intervalo de confianza incluye el cero.

Estos resultados permiten acotar la evidencia previa, la principal diferencia territorial entre las razones examinadas corresponde a los quehaceres del hogar.

## Metodología

Este proyecto desarrolla un análisis descriptivo de las brechas de género en la participación laboral y la distribución de las responsabilidades de cuidado en Chile, a partir de los microdatos de la Encuesta de Caracterización Socioeconómica Nacional (CASEN) 2024.

Para dimensionar las asimetrías territoriales y de género, las estimaciones se estructuran en dos universos de análisis:

* **Participación laboral:** Se evalúa sobre la población en edad de trabajar (15 años o más),considerando a las personas ocupadas y desocupadas como parte de la fuerza de trabajo. Los resultados se desagregan por sexo y zona de residencia (urbana y rural).

* **Trabajo doméstico y de cuidados:** Se focaliza en la población económicamente inactiva (15 años o más), examinando los motivos declarados para no buscar empleo relacionados con las responsabilidades de cuidado y los quehaceres del hogar..

**Estrategia de estimación:** Las estimaciones incorporan el diseño muestral complejo de CASEN 2024, mediante factores de expansión, estratos y unidades primarias de muestreo (UPM). Los resultados se reportan como porcentajes, brechas en puntos porcentuales (pp) e intervalos de confianza del 95%.

*Alcance metodológico:* Este estudio tiene un carácter estrictamente exploratorio y descriptivo; en consecuencia, las diferencias observadas entre grupos no deben interpretarse como efectos causales.

## Diccionario de datos

Para garantizar la trazabilidad del análisis, este repositorio incluye un diccionario que documenta las variables originales de CASEN 2024, las variables derivadas y los indicadores gráficos. Cada entrada detalla su definición, origen, formato, unidad de medida, universo de análisis, rango de valores esperados y tratamiento de datos perdidos.

**[Consultar diccionario de datos](datos/diccionario_variables.csv)**

**Nota de reproducibilidad:** Este archivo se construye de forma automatizada ejecutando
scripts/05_diccionario.R.

## Validación y calidad de los datos

Para asegurar la integridad y consistencia interna de los datos procesados, se implementaron controles automatizados de validación estructural, de contenido, de dominio y de tratamiento de valores faltantes sobre las variables e indicadores del proyecto. 

Todas las pruebas ejecutadas superaron satisfactoriamente los umbrales y reglas definidas. *Alcance metodológico:* Las pruebas ejecutadas superaron satisfactoriamente las reglas de consistencia definidas para las variables e indicadores del análisis. Alcance metodológico: Si bien estas verificaciones permiten detectar anomalías en la calidad de los datos, no sustituyen una auditoría independiente de las estimaciones estadísticas.

**[Consultar resultados de validación](resultados/validacion_calidad.csv)**

**Nota de reproducibilidad:** El flujo completo de pruebas y aserciones se encuentra implementado y documentado en
scripts/04_validacion_proyecto.R.

## Organización del Repositorio 
El repositorio está organizado para facilitar el desarrollo y la reproducibilidad del análisis, siguiendo las distintas etapas del procesamiento y visualización de datos.

```text
trabajo_final_vd/
├── datos/
│   ├── 01_datos_crudos/
│   ├── 02_datos_consolidados/
│   │   ├── participacion_nacional.csv
│   │   ├── participacion_zona.csv
│   │   ├── cuidados_zona.csv
│   │   ├── tipos_cuidado.csv
│   │   └── brechas_cuidado.csv
│   └── diccionario_variables.csv
├── scripts/
│   ├── 01_preparacion.R
│   ├── 02_indicadores.R
│   ├── 03_visualizaciones.R
│   ├── 04_validacion_proyecto.R
│   └── 05_diccionario.R
├── resultados/
│   ├── 01_graficos/
│   └── validacion_calidad.csv
├── informe_final/
├── docs/
├── README.md
├── .gitignore
└── trabajo_final_vd.Rproj
```

datos/01_datos_crudos/: contiene los microdatos originales de CASEN 2024, que no se publican en el repositorio.

datos/02_datos_consolidados/: contiene los cinco archivos CSV de indicadores y brechas estimadas.

datos/diccionario_variables.csv: documenta las variables originales, derivadas y los indicadores utilizados.

scripts/: contiene los códigos R para preparar los datos, estimar indicadores, generar visualizaciones, validar resultados y construir el diccionario.

resultados/01_graficos/: contiene las cuatro visualizaciones elaboradas con ggplot2.

resultados/validacion_calidad.csv: contiene los resultados de los controles automatizados de calidad.

informe_final/: contiene los archivos del informe del proyecto.

docs/: contiene archivos asociados a la publicación del informe.

README.md: presenta las preguntas de investigación, los resultados, la metodología y la documentación del proyecto.

## Reproducibilidad

El análisis se desarrolla en R y RStudio a partir de los microdatos de la Encuesta CASEN 2024. El repositorio reúne el código necesario para preparar los datos, estimar los indicadores, aplicar controles de validación, generar el diccionario de variables y construir las visualizaciones.

Requisitos previos y datos de entrada:
* **Microdatos originales:** Para reproducir el análisis, se requiere descargar la base original de CASEN 2024 y guardarla en la carpeta datos/01_datos_crudos/ con el nombre casen_2024.rdata. Los microdatos originales no se incluyen en el repositorio.
* **Dependencias:** El procesamiento se apoya principalmente en `dplyr`, `haven`, `srvyr`, `survey`, `tidyr` y `ggplot2`, los cuales deben estar instalados previamente.

Ejecución de sripts: 
Los scripts deben ejecutarse desde la raíz del proyecto en el siguiente orden:

```r
source("scripts/01_preparacion.R")
source("scripts/02_indicadores.R")
source("scripts/04_validacion_proyecto.R")
source("scripts/05_diccionario.R")
source("scripts/03_visualizaciones.R")
```

Los resultados se almacenan en las carpetas
`datos/02_datos_consolidados/` y `resultados/`.

## Fuentes de Datos

La base empírica de este proyecto corresponde a los microdatos de la **Encuesta de Caracterización Socioeconómica Nacional (CASEN) 2024**, elaborada por el Ministerio de Desarrollo Social y Familia de Chile y obtenida a través del portal oficial de datos abiertos del Banco Integrado de Datos (BIDAT).

### Ficha técnica de la fuente
* **Institución:** Ministerio de Desarrollo Social y Familia de Chile.
* **Base de datos:** Encuesta CASEN 2024.
* **Portal de descarga:** Banco Integrado de Datos (BIDAT).
* **Formato utilizado:** `.rdata` (base de datos nativa para R).
* **Acceso oficial:** [Base de datos CASEN 2024 – BIDAT](#) *(reemplazar `#` con la URL correspondiente)*.

**Variables seleccionadas:** Del cuestionario original se extrajeron los campos correspondientes a sexo, edad, condición de actividad económica, zona de residencia (urbana/rural) y motivos declarados para no buscar empleo, junto con los factores de expansión y las variables estructurales del diseño muestral complejo.

*Nota de acceso:* Debido al tamaño del archivo, los microdatos originales no se alojan en este repositorio. Sin embargo, para reproducir los resultados, descarga el archivo desde el portal oficial indicado y guárdalo en `datos/01_datos_crudos/casen_2024.rdata`.

# Contexto y Agradecimientos

## Créditos y agradecimientos

Este proyecto constituye el trabajo final del curso **Visualización de Datos Ambientales**, impartido en la Facultad de Agronomía y Sistemas Naturales de la Pontificia Universidad Católica de Chile.

Se extiende un especial agradecimiento a **Sara ([Perfil en GitHub](https://github.com/Saryace))**, profesora de la asignatura, por su guía durante el desarrollo del proyecto, su dedicación pedagógica y su apoyo en la incorporación de herramientas de análisis reproducible y visualización en R y GitHub. 

### Referencias e inspiración metodológica

* **Palmer Penguins (Allison Horst y colaboradores) ([Sitio oficial](https://allisonhorst.github.io/palmerpenguins/):** Conjunto de datos y material didáctico fundamental para el aprendizaje práctico de R, RStudio y la gramática de gráficos, que facilitó la transición hacia el análisis aplicado en este proyecto. 
* **Bastián Olea: ([GitHub](https://github.com/bastianolea))** Sus repositorios abiertos y recursos sobre análisis de datos sociales en R —en particular aquellos enfocados en brechas de género y desigualdades territoriales— representaron una referencia metodológica y estética directa para el diseño de las visualizaciones. 

El conjunto de estos aportes resultó determinante para consolidar las competencias de programación, validación y comunicación visual aplicadas en este repositorio.

## Uso del repositorio y retroalimentación

Este repositorio tiene fines estrictamente académicos y busca documentar y compartir el análisis y la visualización de las brechas de género en la participación laboral y las responsabilidades de cuidado en Chile.

El código, las visualizaciones y la documentación se ponen a disposición como material de consulta y aprendizaje para quienes deseen abordar análisis similares, respetando y citando las fuentes originales de información.

Dado que este proyecto forma parte de mi aprendizaje en R, RStudio y GitHub, son muy bienvenidos todos los comentarios, sugerencias y propuestas de mejora sobre el código, la reproducibilidad, las decisiones metodológicas o el diseño visual.

**Retroalimentación:** Este proyecto forma parte de mi proceso de aprendizaje en R y visualización de datos. Cualquier comentario, pregunta o sugerencia de mejora es bienvenido y puede compartirse abriendo una Issue en este repositorio.

**Uso de inteligencia artificial:** Durante el desarrollo de este proyecto se utilizó ChatGPT (OpenAI) como herramienta de apoyo para el aprendizaje de R, la elaboración y depuración de código, la resolución de errores de programación y la comprensión de procedimientos de análisis y visualización de datos. Su utilización formó parte de un proceso de aprendizaje práctico, en el que el código y los resultados fueron revisados y ejecutados en RStudio.

## Licencia y reutilización

Este repositorio tiene fines académicos, educativos y de sensibilización sobre las brechas de género en Chile. Sus materiales originales se ponen a disposición para fomentar el aprendizaje, la investigación y la difusión del conocimiento.

### Se aplican las siguientes licencias: 
* **Textos, gráficos y visualizaciones originales:** Bajo licencia [Creative Commons Atribución-NoComercial 4.0 Internacional (CC BY-NC 4.0)](https://creativecommons.org/licenses/by-nc/4.0/deed.es).
* **Código y scripts en R:** Bajo licencia [PolyForm Noncommercial License 1.0.0](https://polyformproject.org/licenses/noncommercial/1.0.0/).

**Condiciones de atribución:** Al reutilizar estos materiales, se solicita citar como fuente el repositorio [`constanzacristi-bit/genero-trabajo-cuidados-chile`](https://github.com/constanzacristi-bit/genero-trabajo-cuidados-chile), conservar los avisos de licencia correspondientes e indicar si se realizaron modificaciones.

*Nota sobre material de terceros:* Los microdatos originales de la Encuesta CASEN 2024 y demás recursos externos referenciados no están cubiertos por estas licencias y se rigen por los términos de uso establecidos por sus respectivas instituciones de origen.
