# Brechas de género en la participación laboral y las responsabilidades de cuidado: diferencias entre zonas urbanas y rurales de Chile

Las brechas de género en la participación laboral constituyen un desafío crucial para la equidad económica en Chile. Si bien la evidencia nacional muestra que la distribución desigual del trabajo no remunerado y de cuidados restringe la inserción laboral de las mujeres, los promedios nacionales pueden ocultar diferencias importantes entre zonas urbanas y rurales del país. ¿Qué ocurre cuando comparamos estas realidades territoriales? ¿Se mantienen las mismas brechas?

Este proyecto realiza una exploración inicial de los datos de la Encuesta de Caracterización Socioeconómica Nacional (CASEN) 2024 para examinar cómo se manifiestan estas brechas en distintos contextos territoriales y qué importancia tienen las responsabilidades de cuidado y los quehaceres domésticos entre las razones declaradas para no buscar empleo.

## Pregunta principal

¿Cómo varía la brecha de género en la participación laboral entre zonas urbanas y rurales de Chile, y qué importancia tienen las responsabilidades de cuidado entre las razones declaradas para no buscar empleo?

## Preguntas exploratorias

1. ¿Qué revelan los promedios nacionales sobre las brechas de género en la participación laboral?
2. ¿Cómo varían estas brechas entre zonas urbanas y rurales?
3. ¿Existen diferencias de género y territoriales en las razones declaradas para no buscar empleo?
4. ¿Qué importancia tienen las responsabilidades de cuidado y los quehaceres domésticos entre estas razones?

## Resultados y visualizaciones

### 1. La brecha nacional en la participación laboral

En Chile, la participación laboral masculina alcanza el 73,1 %, mientras que la femenina llega al 53,5 %, lo que representa una brecha de aproximadamente 19,7 puntos porcentuales, calculada a partir de las estimaciones sin redondear.

Este resultado constituye un punto de partida para el análisis. Aunque la brecha nacional es amplia, su magnitud no necesariamente es homogénea entre territorios.

### 2. La brecha de género es mayor en las zonas rurales

Al incorporar la dimensión territorial, se observa una brecha de 28,3 puntos porcentuales en la participación laboral de las zonas rurales, frente a 18,7 puntos porcentuales en las zonas urbanas.

Estos resultados muestran que los promedios nacionales ocultan diferencias entre territorios. La tasa de participación laboral de las mujeres rurales alcanza el 38,7 %, por debajo del 55,3 % observado entre las mujeres urbanas.

### 3. Cuidados y quehaceres domésticos entre las razones para no buscar empleo

Al examinar los motivos declarados para no buscar empleo, también surgen diferencias importantes. Entre las mujeres económicamente inactivas de 15 años o más, el 40,6 % de las residentes en zonas rurales declara como motivo principal una responsabilidad de cuidado o los quehaceres domésticos, frente al 32,4 % de las mujeres urbanas. Entre los hombres inactivos, estas proporciones son del 5,0 % en zonas rurales y del 3,5 % en zonas urbanas.

Por lo tanto, se observan diferencias relevantes por sexo y territorio en las razones declaradas para no buscar empleo.

### 4. ¿Qué responsabilidades presentan las mayores diferencias territoriales?

Entre las mujeres inactivas, las diferencias entre zonas rurales y urbanas varían según el motivo declarado. La mayor divergencia corresponde a los quehaceres del hogar, cuya proporción es 8,66 puntos porcentuales más alta en las zonas rurales. En el cuidado de niños y niñas, la diferencia rural-urbana es de −1,82 puntos porcentuales, lo que indica una mayor proporción en las zonas urbanas.

En el cuidado de personas mayores, la diferencia es de +0,95 puntos porcentuales a favor de las zonas rurales. En el cuidado de otros familiares, se observa una diferencia de +0,37 puntos porcentuales, que no resulta estadísticamente significativa según el intervalo de confianza calculado, que incluye el cero.

En conjunto, los resultados indican que la principal diferencia territorial entre los motivos examinados corresponde a los quehaceres del hogar.

## Metodología

Este proyecto desarrolla un análisis descriptivo de las brechas de género en la participación laboral y de los motivos asociados a las responsabilidades de cuidado en Chile, a partir de los microdatos de CASEN 2024.

Las estimaciones se estructuran en dos universos de análisis:

- **Participación laboral:** se evalúa en la población de 15 años o más. Las personas ocupadas y desocupadas integran la fuerza de trabajo, y los resultados se desagregan por sexo y zona de residencia (urbana o rural).
- **Trabajo doméstico y de cuidados:** se estudian los motivos declarados para no buscar empleo entre las personas económicamente inactivas de 15 años o más, con especial atención a las responsabilidades de cuidado y los quehaceres del hogar.

**Estrategia de estimación:** Las estimaciones incorporan el diseño muestral complejo de CASEN 2024 mediante factores de expansión, estratos y unidades primarias de muestreo (UPM). Los resultados se presentan como porcentajes, brechas en puntos porcentuales (pp) e intervalos de confianza del 95 %.

**Alcance metodológico:** El estudio es exploratorio y descriptivo. Las diferencias observadas entre grupos no deben interpretarse como efectos causales. Tampoco se mide directamente el tiempo dedicado al cuidado o al trabajo doméstico.

## Diccionario de datos

Para facilitar la trazabilidad del análisis, el repositorio incluye un diccionario que documenta las variables originales de CASEN 2024, las variables derivadas y los indicadores consolidados. Cada entrada especifica su descripción, origen, tipo, unidad de medida, universo de análisis, valores esperados y tratamiento de valores faltantes.

**[Consultar diccionario de datos](datos/diccionario_variables.csv)**

**Nota de reproducibilidad:** El archivo se genera ejecutando `scripts/05_diccionario.R`.

## Validación y calidad de los datos

Se implementaron controles automatizados de validación estructural, de contenido, de dominio y de valores faltantes sobre las variables e indicadores del proyecto.

Los controles ejecutados cumplieron las reglas de consistencia definidas. Estas verificaciones permiten detectar posibles problemas de calidad de los datos, pero no sustituyen una revisión independiente de las estimaciones estadísticas.

**[Consultar resultados de validación](resultados/validacion_calidad.csv)**

**Nota de reproducibilidad:** El procedimiento se encuentra en `scripts/04_validacion_proyecto.R`.

## Organización del repositorio

El repositorio está organizado según las etapas de preparación, análisis, validación y visualización de datos:

```text
trabajo_final_vd/
├── datos/
│   ├── 01_datos_crudos/                # Carpeta local; microdatos no publicados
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

- **`datos/01_datos_crudos/`:** contiene localmente los microdatos originales, excluidos de GitHub por su tamaño.
- **`datos/02_datos_consolidados/`:** almacena cinco archivos CSV con indicadores y brechas estimadas.
- **`datos/diccionario_variables.csv`:** documenta las variables e indicadores utilizados.
- **`scripts/`:** contiene el código R de preparación, estimación, visualización, validación y documentación.
- **`resultados/01_graficos/`:** contiene las cuatro visualizaciones elaboradas con `ggplot2`.
- **`resultados/validacion_calidad.csv`:** registra los controles automatizados de calidad.
- **`informe_final/`:** contiene los archivos del informe del proyecto.
- **`docs/`:** contiene archivos asociados a la publicación del informe.
- **`README.md`:** presenta el proyecto, su metodología, resultados y documentación.

## Reproducibilidad

El análisis se desarrolla en R y RStudio a partir de los microdatos de CASEN 2024. El repositorio reúne el código de preparación de datos, estimación de indicadores, validación, generación del diccionario y elaboración de visualizaciones.

**Requisitos previos y datos de entrada:**

- **Microdatos originales:** descargar la base CASEN 2024 en formato RDATA y guardarla en `datos/01_datos_crudos/` con el nombre `casen_2024.rdata`. El archivo no se incluye en el repositorio debido a su tamaño.
- **Dependencias:** instalar los paquetes requeridos por los scripts, entre ellos `dplyr`, `haven`, `srvyr`, `survey`, `tidyr` y `ggplot2`.

**Ejecución de scripts:** Desde la raíz del proyecto, ejecutar los archivos en este orden:

```r
source("scripts/01_preparacion.R")
source("scripts/02_indicadores.R")
source("scripts/04_validacion_proyecto.R")
source("scripts/05_diccionario.R")
source("scripts/03_visualizaciones.R")
```

Los indicadores consolidados se almacenan en `datos/02_datos_consolidados/`; los gráficos y el registro de validación se encuentran en `resultados/`.

## Fuentes de datos

La fuente principal es la **Encuesta de Caracterización Socioeconómica Nacional (CASEN) 2024**, elaborada por el Ministerio de Desarrollo Social y Familia de Chile. Los microdatos utilizados se descargaron desde el Banco Integrado de Datos (BIDAT).

### Ficha de la fuente

- **Institución:** Ministerio de Desarrollo Social y Familia de Chile.
- **Base de datos:** CASEN 2024.
- **Portal de descarga:** Banco Integrado de Datos (BIDAT).
- **Formato utilizado:** RDATA (`.rdata`).
- **Enlace de origen:** [Base de datos CASEN 2024 – BIDAT](https://bidat.gob.cl/details/ficha/dataset/base-de-datos-casen-2024).

**Variables seleccionadas:** sexo, edad, condición de actividad económica, zona de residencia, motivos declarados para no buscar empleo, factores de expansión y variables del diseño muestral.

**Nota de acceso:** Debido al tamaño del archivo, los microdatos originales no se alojan en este repositorio. Para reproducir el análisis, deben descargarse desde la fuente oficial indicada y guardarse como `datos/01_datos_crudos/casen_2024.rdata`.

## Contexto y agradecimientos

### Créditos y agradecimientos

Este proyecto constituye el trabajo final del curso **Visualización de Datos Ambientales**, impartido en la Facultad de Agronomía y Sistemas Naturales de la Pontificia Universidad Católica de Chile.

Se agradece especialmente a **Sara ([perfil de GitHub](https://github.com/Saryace))**, profesora de la asignatura, por su orientación durante el desarrollo del proyecto, su dedicación pedagógica y su apoyo en el aprendizaje de herramientas de análisis reproducible y visualización de datos en R y GitHub.

### Referencias e inspiración metodológica

- **[Palmer Penguins](https://allisonhorst.github.io/palmerpenguins/) (Allison Horst y colaboradores):** recurso didáctico que contribuyó al aprendizaje práctico de R, RStudio y visualización de datos.
- **[Bastián Olea](https://github.com/bastianolea):** sus repositorios y recursos de análisis y visualización de datos sociales en R constituyeron una referencia metodológica y visual para este proyecto.

Estos recursos contribuyeron al aprendizaje de programación, validación y comunicación visual de datos.

## Uso del repositorio y retroalimentación

El código, las visualizaciones y la documentación se comparten como material de consulta y aprendizaje para quienes deseen desarrollar análisis similares, de acuerdo con las condiciones de reutilización indicadas más abajo.

Dado que este proyecto forma parte de mi proceso de aprendizaje de R, RStudio y GitHub, los comentarios, preguntas y sugerencias de mejora son bienvenidos. Pueden compartirse mediante la sección [Issues del repositorio](https://github.com/constanzacristi-bit/genero-trabajo-cuidados-chile/issues).

**Uso de inteligencia artificial:** Durante el desarrollo del proyecto se utilizó ChatGPT (OpenAI) como apoyo para aprender R, elaborar y depurar código, resolver errores de programación y comprender procedimientos de análisis y visualización. El código y los resultados fueron revisados y ejecutados en RStudio.

## Licencia y reutilización

Los materiales originales de este repositorio se comparten para facilitar el aprendizaje, la investigación y la sensibilización sobre las brechas de género en Chile, bajo las siguientes licencias:

- **Textos, gráficos y visualizaciones originales:** [Creative Commons Atribución–NoComercial 4.0 Internacional (CC BY-NC 4.0)](https://creativecommons.org/licenses/by-nc/4.0/deed.es).
- **Código y scripts en R:** [PolyForm Noncommercial License 1.0.0](https://polyformproject.org/licenses/noncommercial/1.0.0/).

**Atribución:** Al reutilizar los materiales, se solicita citar como fuente el [repositorio original del proyecto](https://github.com/constanzacristi-bit/genero-trabajo-cuidados-chile), conservar los avisos de licencia correspondientes e indicar las modificaciones realizadas cuando corresponda.

*Materiales de terceros:* Los microdatos originales de CASEN 2024 y otros recursos externos no están cubiertos por estas licencias y mantienen sus propias condiciones de uso.
