datos <- read.csv("Datos/practica.csv")

# Revisar los datos
print(datos)
cat("Registros recibidos:", nrow(datos), "\n")

# Eliminar registros incompletos
completos <- na.omit(datos)
cat("Registros analizados:", nrow(completos), "\n")
cat("Registros excluidos:", nrow(datos) - nrow(completos), "\n")

# Calcular promedios y desviaciones estándar
cat("Promedio de horas:", mean(completos$horas), "\n")
cat("Desviación estándar de horas:", sd(completos$horas), "\n")
cat("Promedio de puntaje:", mean(completos$puntaje), "\n")
cat("Desviación estándar de puntaje:", sd(completos$puntaje), "\n")

# Gráfico de dispersión
plot(completos$horas, completos$puntaje,
     xlab = "Horas de práctica por semana",
     ylab = "Puntaje de evaluación",
     main = "Horas de práctica y puntaje")

# Correlación de Pearson
resultado <- cor.test(completos$horas, completos$puntaje)
print(resultado)
resumen <- data.frame(
  variable = c("horas", "puntaje"),
  media = c(mean(completos$horas), mean(completos$puntaje)),
  desviacion_estandar = c(sd(completos$horas), sd(completos$puntaje))
)

write.csv(resumen, "resultados/resumen.csv", row.names = FALSE)

# Guardar gráfico
png("resultados/dispersion.png")
plot(completos$horas, completos$puntaje,
     xlab = "Horas de práctica por semana",
     ylab = "Puntaje de evaluación",
     main = "Horas de práctica y puntaje")
dev.off()

# Guardar resultados de correlación
capture.output(resultado, file = "resultados/correlacion.txt")

# Guardar información de la sesión
capture.output(sessionInfo(), file = "resultados/sesion.txt")