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
