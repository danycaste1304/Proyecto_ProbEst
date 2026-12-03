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

Este proyecto tiene como objetivo aplicar conceptos de probabilidad
y estadística mediante simulaciones computacionales en R,
comparando los resultados experimentales con los valores teóricos.

Se analiza la generación de números pseudoaleatorios, la ley de
los grandes números, las distribuciones de probabilidad y la
construcción e interpretación de intervalos de confianza.

## Estructura del repositorio

| Archivo | Descripción |
|---|---|
| `Ejercicio_1.R` | Generación de números pseudoaleatorios y análisis de la distribución uniforme. |
| `Ejercicio_2.R` | Simulación de un juego de azar y cálculo de la ganancia esperada. |
| `Ejercicio_3.R` | Distribución de probabilidades de la suma de dos dados. |
| `Ejercicio_4.R` | Construcción y simulación de intervalos de confianza. |
| `README.md` | Documentación general del proyecto. |

## Contenido

### Ejercicio 1. Números pseudoaleatorios

- Generación de muestras uniformes de tamaños 50, 500 y 5000.
- Cálculo de la media y varianza muestral.
- Comparación con los valores teóricos.
- Construcción de histogramas.
- Análisis del efecto del tamaño muestral.

### Ejercicio 2. Ganancia al lanzar un dado

- Cálculo de la ganancia esperada mediante probabilidad.
- Simulación de 1000 juegos.
- Comparación de la ganancia teórica y experimental.
- Análisis de la ley de los grandes números.

### Ejercicio 3. Suma de dos dados

- Simulación de 50 000 lanzamientos de dos dados justos.
- Construcción de una tabla de frecuencias.
- Representación mediante un diagrama de barras.
- Comparación de las probabilidades observadas y teóricas.
- Identificación de las sumas más probables.

### Ejercicio 4. Intervalos de confianza

- Construcción de intervalos de confianza del 95 % para las
  muestras del ejercicio 1.
- Comparación del ancho de los intervalos según el tamaño muestral.
- Simulación de 100 intervalos de confianza.
- Análisis de la cobertura observada y del nivel de confianza.

## Requisitos

- [R](https://www.r-project.org/)
- [RStudio](https://posit.co/download/rstudio-desktop/) (opcional)
- Git (opcional)

## Ejecución

Clonar el repositorio:

```bash
git clone https://github.com/danycaste1304/Proyecto_ProbEst.git
cd Proyecto_ProbEst
```

Abrir el directorio del proyecto en RStudio o ejecutar los
scripts desde la consola de R:

```r
source("Ejercicio_1.R")
source("Ejercicio_2.R")
source("Ejercicio_3.R")
source("Ejercicio_4.R")
```

Se recomienda ejecutar los ejercicios en orden, ya que el
ejercicio 4 utiliza las muestras generadas en el ejercicio 1.

## Reproducibilidad

Se utiliza `set.seed()` para fijar las semillas de las
simulaciones y garantizar que los resultados sean reproducibles
bajo la misma configuración de R.

## Resultados principales

- Las medias y varianzas muestrales se aproximan a los valores
  teóricos al aumentar el tamaño de las muestras.
- La ganancia promedio simulada fue de $0,164 por juego,
  cercana al valor esperado de $0,1667.
- La suma más frecuente al lanzar dos dados fue 7, con una
  frecuencia relativa del 16,628 %.
- El ancho de los intervalos de confianza disminuyó al aumentar
  el tamaño muestral.
- De los 100 intervalos de confianza simulados, 96 contenían
  la media poblacional, obteniendo una cobertura del 96 %.

---

Proyecto académico desarrollado para el curso de Probabilidad
y Estadística de la Universidad San Francisco de Quito.
