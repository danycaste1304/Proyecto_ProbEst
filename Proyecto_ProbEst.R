# Proyecto de Probabilidad y Estadística — USFQ, NRC 3756
# Daniela Castellanos, Jeanneth Cabascango, Nikola Basic y Camila Granda
# Script independiente: ejecutar desde el directorio donde se guardarán los gráficos.
# No requiere paquetes adicionales ni otros scripts.

cat("\n========== EJERCICIO 1 ==========\n")

# =====================================================================
# Proyecto Probabilidad y Estadística — Ejercicio 1
# Números pseudoaleatorios U(0,1) en R: media, varianza e histogramas
# =====================================================================

# --- Generador y papel de la semilla ---------------------------------
# R usa por defecto el algoritmo Mersenne-Twister.
RNGkind("Mersenne-Twister", "Inversion", "Rejection")
print(RNGkind())

# Con la misma semilla se obtiene la misma secuencia 
set.seed(123); x1 <- runif(3)
set.seed(123); x2 <- runif(3)
set.seed(456); x3 <- runif(3)
cat("Misma semilla, misma secuencia:", identical(x1, x2), "\n")
cat("Semillas distintas, distinta secuencia:", identical(x1, x3), "\n")

# --- Generación de las muestras ---------------------------------------
set.seed(2026)                                   # semilla del proyecto
tamanos  <- c(50, 500, 5000) 
muestras <- lapply(tamanos, function(n) runif(n, min = 0, max = 1)) #lapply->lista
names(muestras) <- paste0("n", tamanos)          

# Valores teóricos de U(0,1) donde a=0 y b=1
mu_teo  <- 1/2                                   # (a+b)/2
var_teo <- 1/12                                  # (b-a)^2/12

# --- 1a) Media y varianza muestrales vs. teóricas ---------------------
tabla1 <- data.frame(
  n         = tamanos,
  media     = sapply(muestras, mean), #sapply->vector
  varianza  = sapply(muestras, var)              # divisor n-1, tipo s^2
)
tabla1$err_media   <- abs(tabla1$media - mu_teo) #error en media
tabla1$err_var_rel <- 100 * abs(tabla1$varianza - var_teo) / var_teo   # en %
print(round(tabla1, 4))

# --- 1b) Histogramas ---------------------------------------------------
# Escala de densidad, mismas 10 clases en los tres para poder comparar.
clases <- seq(0, 1, by = 0.1)
densidad_max <- max(sapply(muestras, function(x)
  max(hist(x, breaks = clases, plot = FALSE)$density)))
png("Histogramas.png", width = 9, height = 3, units = "in", res = 300)
par(mfrow = c(1, 3))
for (i in 1:3) {
  hist(muestras[[i]], breaks = clases, freq = FALSE,
       ylim = c(0, 1.1 * densidad_max), col = "grey85",
       main = paste("n =", tamanos[i]), xlab = "x", ylab = "Densidad")
}
dev.off()

cat("\n========== EJERCICIO 2 ==========\n")

# ============================================================
# Ejercicio 2: Juego del dado
# Se gana $1 si sale un 6 y $0 en cualquier otro caso
# ============================================================

set.seed(123)  # semilla para que los resultados sean reproducibles

# ---------- a) Ganancia esperada teórica ----------
p <- 1/6                                  # P(sale 6) con un dado justo
ganancia_teorica <- 1 * p + 0 * (1 - p)   # E[X] = sum x * P(X = x)
varianza_teorica <- p * (1 - p)           # X ~ Bernoulli(1/6) -> Var = p(1-p)
cat("Ganancia esperada teórica:", round(ganancia_teorica, 4), "\n")
cat("Varianza teórica:", round(varianza_teorica, 4), "\n")

# ---------- b) Simulación de n = 1000 juegos ----------
n <- 1000
dados <- sample(1:6, size = n, replace = TRUE)  # resultado de cada lanzamiento
ganancias <- ifelse(dados == 6, 1, 0)           # $1 si sale 6, $0 si no

# Tabla de frecuencias de las ganancias
tabla <- table(ganancias)
print(tabla)
print(prop.table(tabla))

# ---------- c) Ganancia promedio simulada ----------
ganancia_promedio <- mean(ganancias)
cat("Ganancia promedio simulada:", ganancia_promedio, "\n")

# ---------- d) Comparación teórica vs. simulada ----------
diferencia <- ganancia_promedio - ganancia_teorica
error_estandar <- sqrt(varianza_teorica / n)    # desviación típica de la media muestral
cat("Diferencia (simulada - teórica):", round(diferencia, 4), "\n")
cat("Error relativo (%):", round(100 * abs(diferencia) / ganancia_teorica, 2), "\n")
cat("Error estándar teórico de la media:", round(error_estandar, 4), "\n")
cat("Diferencia en errores estándar:", round(diferencia / error_estandar, 2), "\n")

# ---------- e) Ley de los Grandes Números ----------
# Promedio acumulado de la ganancia después de cada juego
promedio_acumulado <- cumsum(ganancias) / (1:n)

png("convergencia.png", width = 1600, height = 1000, res = 200)
plot(1:n, promedio_acumulado, type = "l", col = "steelblue", lwd = 2,
     ylim = c(0, 0.5),
     xlab = "Número de juegos", ylab = "Ganancia promedio acumulada ($)",
     main = "Convergencia de la ganancia promedio (Ley de los Grandes Números)")
abline(h = ganancia_teorica, col = "red", lty = 2, lwd = 2)
legend("topright", legend = c("Promedio simulado", "Valor teórico = 1/6"),
       col = c("steelblue", "red"), lty = c(1, 2), lwd = 2)
dev.off()

# Promedio en algunos puntos para comentar en el informe
puntos <- c(10, 50, 100, 500, 1000)
print(data.frame(juegos = puntos,
                 promedio = round(promedio_acumulado[puntos], 4),
                 teorico = round(ganancia_teorica, 4)))

cat("\n========== EJERCICIO 3 ==========\n")

#Ejercicio 3: Considere el experimento de lanzar dos dados justos y analizar la distribución de la suma de sus 
#resultados.

#Dado 1 (solo representación)
dado_1 <- c(1:6)

#Dado 2 (solo representación)
dado_2 <- c(1:6)

#literal a)
set.seed(123)
n <- 50000

#suma
suma <- numeric(n)

for (i in 1:n){
    suma[i] <- sum(sample(1:6, size = 2, replace = TRUE))
}  

cat("Suma primera tirada:", suma[1], "\n")

cat("Suma quinta tirada:", suma[5], "\n")

#b)

frecuencia_ab <- table(suma)
frecuencia_ac <- cumsum(frecuencia_ab)
frecuencia_rel <- frecuencia_ab / n
frecuencia_porcentual <- frecuencia_rel * 100
frecuencia_rel_acum <- cumsum(frecuencia_rel)

tabla_frecuencias <- data.frame(
    Suma = as.numeric(names(frecuencia_ab)),
    Frecuencia = as.numeric(frecuencia_ab),
    Frecuencia_Acumulada = as.numeric(frecuencia_ac),
    Frecuencia_Relativa = as.numeric(frecuencia_rel),
    Frecuencia_Porcentual = as.numeric(frecuencia_porcentual),
    Frecuencia_Relativa_Acumulada = as.numeric(frecuencia_rel_acum)
)

print (tabla_frecuencias, row.names = FALSE)

#c)

png("Barras.png", width = 8, height = 4.5, units = "in", res = 300)
barplot(
    frecuencia_ab,
    main = "Sumas observadas",
    xlab = "Suma de los dados",
    ylab = "Frecuencia"
)
dev.off()

#d)
prob <- numeric(12)
for (i in 1:6){
    for (j in 1:6){
        prob[i + j] <- prob[i + j] + 1
    }  
}  

for (i in 2:12){
    prob[i] <- prob[i] / 36
}  

tabla_comparativa <- data.frame(
  Suma = 2:12,
  Observada = as.numeric(table(factor(suma, levels = 2:12))) / n,
  Teorica = prob[2:12]
)

tabla_comparativa$Diferencia <- tabla_comparativa$Observada - tabla_comparativa$Teorica
print(tabla_comparativa, row.names = FALSE)

# e) Suma más probable observada y teórica
cat("Suma más frecuente:", tabla_comparativa$Suma[which.max(tabla_comparativa$Observada)], "\n")
cat("Suma más probable teóricamente:", tabla_comparativa$Suma[which.max(tabla_comparativa$Teorica)], "\n")

cat("\n========== EJERCICIO 4 ==========\n")

#Ejercicio 4
# Intervalos de confianza del 95 % para la media


# 4a) Se reutilizan las muestras y la media teórica del ejercicio 1.

# Función que construye un IC del 95 % usando la distribución t de Student.
intervalo95 <- function(x) {
  n <- length(x)
  media <- mean(x)
  s <- sd(x)                         # desviación estándar muestral
  t_crit <- qt(0.975, df = n - 1)    # cuantil positivo de Student
  margen <- t_crit * s / sqrt(n)
  c(inferior = media - margen, superior = media + margen)
}

# Calcular los tres intervalos y comprobar si contienen a mu = 0.5.
limites <- t(sapply(muestras, intervalo95))
tabla4 <- data.frame(
  n = tamanos,
  media = sapply(muestras, mean),
  desviacion = sapply(muestras, sd),
  inferior = limites[, "inferior"],
  superior = limites[, "superior"]
)
tabla4$ancho <- tabla4$superior - tabla4$inferior
tabla4$contiene <- tabla4$inferior <= mu_teo & tabla4$superior >= mu_teo
rownames(tabla4) <- NULL
# Redondear solo para mostrar los resultados, no antes de calcularlos.
tabla_mostrar <- tabla4
tabla_mostrar[2:6] <- lapply(tabla_mostrar[2:6], round, digits = 4)
print(tabla_mostrar)

# --- 4b) Simular 100 muestras independientes de tamaño 50 -------------
# Semilla propia de este literal para que el resultado sea reproducible.
set.seed(2027)
B <- 100
n <- 50
# Cada columna contiene una muestra de 50 observaciones uniformes.
muestras_b <- replicate(B, runif(n, min = 0, max = 1))
limites_b <- apply(muestras_b, 2, intervalo95)
medias_b <- colMeans(muestras_b)
contiene_b <- limites_b["inferior", ] <= mu_teo &
              limites_b["superior", ] >= mu_teo

# Contar intervalos que contienen y que no contienen la media teórica.
cat("Contienen a 0.5:", sum(contiene_b), "de", B, "\n")
cat("No contienen a 0.5:", sum(!contiene_b), "de", B, "\n")
cat("Cobertura observada:", 100 * mean(contiene_b), "%\n")
cat("Cobertura nominal:", 95, "%\n")
cat("Indices que no contienen a 0.5:", which(!contiene_b), "\n")

# --- Gráfica de los 100 intervalos ------------------------------------
# Gris: contiene la media teórica. Rojo: no la contiene.
colores <- ifelse(contiene_b, "grey45", "firebrick3")
png("Intervalos_confianza.png", width = 9, height = 3.5,
    units = "in", res = 300)
par(mar = c(4, 4.3, 2.6, 1) + 0.1)
ylim <- range(limites_b, mu_teo)
# Añadir espacio en la parte superior para que la leyenda no tape datos.
ylim[2] <- ylim[2] + 0.12 * diff(ylim)
plot(seq_len(B), medias_b, type = "n", ylim = ylim,
     xlab = "Número de muestra", ylab = "Intervalo de confianza",
     main = "100 intervalos de confianza del 95 % (n = 50)")
segments(seq_len(B), limites_b["inferior", ],
         seq_len(B), limites_b["superior", ], col = colores, lwd = 1.2)
points(seq_len(B), medias_b, pch = 16, cex = 0.45, col = colores)
abline(h = mu_teo, col = "steelblue4", lty = 2, lwd = 1.5)
legend("top", legend = c("Contiene a 0.5", "No contiene a 0.5", "Media teórica"),
       col = c("grey45", "firebrick3", "steelblue4"),
       lty = c(1, 1, 2), lwd = c(1.2, 1.2, 1.5),
       bty = "n", horiz = TRUE, cex = 0.8)
dev.off()

cat("\nGráficos generados en:", getwd(), "\n")
