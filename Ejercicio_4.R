# =====================================================================
# Proyecto Probabilidad y Estadística — Ejercicio 4
# Intervalos de confianza del 95 % para la media
# =====================================================================

# --- 4a) Recuperar exactamente las muestras del ejercicio 1 -----------
# Estas líneas permiten ejecutar este archivo por separado. Si se integra
# después del ejercicio 1, se pueden omitir porque las muestras ya existen.
RNGkind("Mersenne-Twister")
set.seed(2026)
tamanos <- c(50, 500, 5000)
muestras <- lapply(tamanos, function(n) runif(n, min = 0, max = 1))
names(muestras) <- paste0("n", tamanos)
mu_teo <- 0.5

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
