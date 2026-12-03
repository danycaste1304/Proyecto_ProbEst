
# Proyecto de Probabilidad y Estadística

**Universidad San Francisco de Quito (USFQ)**  
Probabilidad y Estadística | NRC: 3756  
Diciembre de 2026

## Integrantes

- Daniela Castellanos (00337444)
- Jeanneth Cabascango (00337270)
- Nikola Basic (00339179)
- Camila Granda (00341056)

## Descripción

Este proyecto aplica conceptos de probabilidad y estadística
mediante simulaciones computacionales en R, comparando los
resultados experimentales con los valores teóricos.

Se estudia la generación de números pseudoaleatorios,
las distribuciones de probabilidad, la ley de los grandes
números y la construcción e interpretación de intervalos
de confianza.

## Estructura del repositorio

| Archivo | Descripción |
|---|---|
| `Proyecto_ProbEst.R` | Ejecución completa de los cuatro ejercicios y generación de resultados y gráficos. |
| `Ejercicio_1.R` | Números pseudoaleatorios y distribución uniforme. |
| `Ejercicio_2.R` | Simulación de un juego de azar y ganancia esperada. |
| `Ejercicio_3.R` | Distribución de la suma de dos dados. |
| `Ejercicio_4.R` | Construcción y simulación de intervalos de confianza. |
| `Histogramas.png` | Histogramas de las tres muestras uniformes. |
| `convergencia.png` | Convergencia de la ganancia promedio. |
| `Barras.png` | Distribución observada de la suma de dos dados. |
| `Intervalos_confianza.png` | Representación de los 100 intervalos de confianza. |
| `README.md` | Documentación general del proyecto. |

## Contenido del proyecto

### Ejercicio 1. Números pseudoaleatorios

- Generación de muestras uniformes de tamaños 50, 500 y 5000.
- Análisis del generador pseudoaleatorio y el papel de la semilla.
- Cálculo de la media y varianza muestral.
- Comparación con los valores teóricos.
- Construcción de histogramas.
- Análisis del efecto del tamaño muestral.

![Histogramas](Histogramas.png)

### Ejercicio 2. Ganancia al lanzar un dado

- Cálculo de la ganancia esperada teórica.
- Simulación de 1000 juegos.
- Cálculo de la ganancia promedio simulada.
- Comparación de los resultados teóricos y experimentales.
- Análisis de la ley de los grandes números.

![Convergencia](convergencia.png)

### Ejercicio 3. Suma de dos dados

- Simulación de 50 000 lanzamientos de dos dados justos.
- Construcción de una tabla de frecuencias.
- Representación mediante un diagrama de barras.
- Comparación de probabilidades observadas y teóricas.
- Identificación de las sumas más probables.

![Diagrama de barras](Barras.png)

### Ejercicio 4. Intervalos de confianza

- Construcción de intervalos de confianza del 95 % para
  las muestras del ejercicio 1.
- Verificación de si los intervalos contienen la media teórica.
- Comparación del ancho de los intervalos según el tamaño muestral.
- Simulación de 100 intervalos de confianza.
- Análisis de la cobertura observada.
- Interpretación del nivel de confianza del 95 %.

![Intervalos de confianza](Intervalos_confianza.png)

## Requisitos

- [R](https://www.r-project.org/)
- [RStudio](https://posit.co/download/rstudio-desktop/) (opcional)
- Git (opcional)

Los ejercicios utilizan funciones de R base, por lo que no
requieren la instalación de paquetes adicionales.

## Instalación y ejecución

### 1. Clonar el repositorio

```bash
git clone https://github.com/danycaste1304/Proyecto_ProbEst.git
cd Proyecto_ProbEst
```

También se puede descargar el repositorio como archivo ZIP
directamente desde GitHub.

### 2. Ejecutar el proyecto completo

Desde RStudio, establecer la carpeta del repositorio como
directorio de trabajo y ejecutar:

```r
source("Proyecto_ProbEst.R")
```

Alternativamente, desde la terminal:

```bash
Rscript Proyecto_ProbEst.R
```

El archivo `Proyecto_ProbEst.R` integra y ejecuta, sin depender de otros scripts, los cuatro
ejercicios, muestra los resultados numéricos en la consola
y genera automáticamente los gráficos correspondientes.

Las imágenes se guardan en el directorio del proyecto:

- `Histogramas.png`
- `convergencia.png`
- `Barras.png`
- `Intervalos_confianza.png`

### 3. Ejecución individual

Los ejercicios también pueden ejecutarse por separado:

```r
source("Ejercicio_1.R")
source("Ejercicio_2.R")
source("Ejercicio_3.R")
source("Ejercicio_4.R")
```

En el script integrado, el ejercicio 4 reutiliza directamente las muestras del ejercicio 1.
En los archivos individuales, el ejercicio 4 reproduce las muestras mediante la misma semilla.

## Reproducibilidad

Se utiliza la función `set.seed()` para fijar las semillas
de las simulaciones y garantizar la reproducibilidad de los
resultados bajo la misma configuración de R.

| Ejercicio | Semilla |
|---|---|
| Ejercicio 1 | 2026 |
| Ejercicio 2 | 123 |
| Ejercicio 3 | 123 |
| Ejercicio 4a | 2026 |
| Ejercicio 4b | 2027 |

## Resultados principales

| Ejercicio | Resultado |
|---|---|
| 1 | La media, la varianza y los histogramas presentan un mejor ajuste a la distribución uniforme al aumentar el tamaño muestral. |
| 2 | La ganancia promedio simulada fue de $0,164 frente a una ganancia teórica de $0,1667. |
| 3 | La suma más frecuente fue 7, con una frecuencia relativa del 16,628 %, cercana al 16,667 % teórico. |
| 4 | 96 de los 100 intervalos contienen la media poblacional, obteniendo una cobertura del 96 %. |

## Conclusiones

Los resultados obtenidos son consistentes con los conceptos
teóricos estudiados durante el curso. Al aumentar el número
de observaciones, las frecuencias relativas y los estadísticos
muestrales tienden a aproximarse a sus valores teóricos,
en concordancia con la ley de los grandes números.

Asimismo, el aumento del tamaño muestral permite obtener
intervalos de confianza más estrechos y, por tanto,
estimaciones más precisas de la media poblacional.
