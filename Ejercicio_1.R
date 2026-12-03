# =====================================================================
# Proyecto Probabilidad y Estadística — Ejercicio 1
# Números pseudoaleatorios U(0,1) en R: media, varianza e histogramas
# =====================================================================

# --- Generador y papel de la semilla ---------------------------------
# R usa por defecto el algoritmo Mersenne-Twister.
print(RNGkind())

# Con la misma semilla se obtiene la misma secuencia 
<<<<<<< HEAD
set.seed(123); x1 <- runif(3)   # 3 números con semilla 123
set.seed(123); x2 <- runif(3)   # comprobar que se repite la semilla 123
set.seed(456); x3 <- runif(3)   # otra semilla
identical(x1, x2)   # TRUE : misma semilla = misma secuencia
identical(x1, x3)   # FALSE: otra semilla = otra secuencia
=======
set.seed(123); x1 <- runif(3)
set.seed(123); x2 <- runif(3)
set.seed(456); x3 <- runif(3)
cat("Misma semilla, misma secuencia:", identical(x1, x2), "\n")
cat("Semillas distintas, distinta secuencia:", identical(x1, x3), "\n")
>>>>>>> fce1c38 (add: actualización final ejercicios, main completo y readme)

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


