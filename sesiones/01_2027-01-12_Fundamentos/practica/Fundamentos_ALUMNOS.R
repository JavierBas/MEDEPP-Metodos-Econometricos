# MEDEPP 2026-27. Sesión 1. Fundamentos. ALUMNOS

# R base. Datos didácticos, no resultados del HISP.

# Ejecutar desde el principio. T1-T6 son las seis expresiones del ejercicio C.

# Las fórmulas, demostraciones y preguntas de interpretación están en el notebook y el PDF.

# Fundamentos: evaluar un seguro de salud con R

# 3. Ejemplo B resuelto: cargar los datos

# EJEMPLO B RESUELTO. Cada número es el gasto anual por persona de un hogar.
gasto_B <- c(20, 22, 24, 26, 28, 30, 12, 14, 16, 18, 20, 22)

# rep() repite valores. each = 6 crea seis ceros y después seis unos.
# 0 significa sin seguro y 1 significa con seguro.
seguro_B <- rep(c(0, 1), each = 6)

# data.frame() une columnas de igual longitud en una tabla.
# Los nombres antes de = serán los nombres de las columnas.
datos_B <- data.frame(hogar = 1:12, seguro = seguro_B, gasto = gasto_B)
datos_B

# Las medias y su diferencia

# $ selecciona una columna de la tabla.
# == compara valores: produce TRUE o FALSE para cada fila.
# [ ] conserva los gastos de las filas que cumplen la condición.
media_sin_B <- mean(datos_B$gasto[datos_B$seguro == 0])
media_con_B <- mean(datos_B$gasto[datos_B$seguro == 1])

# Siempre calculamos con seguro MENOS sin seguro.
# Un resultado negativo indica menor gasto en el grupo con seguro.
diferencia_B <- media_con_B - media_sin_B
c(media_sin_seguro = media_sin_B, media_con_seguro = media_con_B,
  diferencia = diferencia_B)

# Los hogares y las medias

# La figura muestra los gastos individuales. Cada punto representa un hogar.
# split() separa el vector de gastos según el valor de seguro (0 o 1).
gastos_por_grupo_B <- split(datos_B$gasto, datos_B$seguro)
# Estas opciones ajustan el tamaño en el notebook; no cambian los cálculos.
options(repr.plot.width = 8, repr.plot.height = 4.5)
# par() fija márgenes, fondo blanco y texto legible también fuera del notebook.
par(mar = c(5, 6, 3, 1), las = 1, bg = "white", fg = "#183449",
    col.axis = "#183449", col.lab = "#183449", col.main = "#183449")
stripchart(gastos_por_grupo_B, method = "stack", pch = 16,
           col = c("#52636E", "#007F79"),
           group.names = c("Sin seguro", "Con seguro"),
           xlab = "Gasto directo anual por persona (US$)",
           main = "Ejemplo B: gastos de 12 hogares ficticios", cex = 1.3)
# Los rombos señalan las medias de los grupos, en las filas 1 y 2.
points(c(media_sin_B, media_con_B), c(1, 2), pch = 18, cex = 2)
legend("topright", legend = c("Hogar", "Media del grupo"),
       pch = c(16, 18), bty = "n", cex = 0.9)

# La regresión expresa la misma comparación

# lm() ajusta una regresión por mínimos cuadrados ordinarios.
# En la fórmula gasto ~ seguro, a la izquierda está el resultado.
# A la derecha está la variable explicativa. lm() incluye un intercepto.
# data = datos_B indica en qué tabla debe buscar esas columnas.
modelo_B <- lm(gasto ~ seguro, data = datos_B)

# summary() resume el modelo. $coefficients selecciona la tabla de coeficientes.
# Sus columnas son estimación, error estándar, t y p bilateral frente a cero.
summary(modelo_B)$coefficients

# El error estándar y el intervalo, paso a paso

# var() calcula la varianza muestral con denominador n - 1.
# sum() cuenta los TRUE: en R, cada TRUE equivale a 1 al sumar.
n_sin_B <- sum(datos_B$seguro == 0)
n_con_B <- sum(datos_B$seguro == 1)
var_sin_B <- var(datos_B$gasto[datos_B$seguro == 0])
var_con_B <- var(datos_B$gasto[datos_B$seguro == 1])

# Se combinan las varianzas ponderándolas por sus grados de libertad.
var_combinada_B <- ((n_sin_B - 1) * var_sin_B +
                    (n_con_B - 1) * var_con_B) / (n_sin_B + n_con_B - 2)
# sqrt() calcula la raíz cuadrada. Este EE supone grupos independientes
# y varianza común, tal como se ha establecido para el ejemplo ficticio.
ee_B <- sqrt(var_combinada_B * (1 / n_sin_B + 1 / n_con_B))

# qt() devuelve el cuantil de la distribución t de Student.
# Para un intervalo bilateral del 95% usamos el cuantil 0.975.
grados_libertad_B <- n_sin_B + n_con_B - 2
critico_B <- qt(0.975, df = grados_libertad_B)
intervalo_manual_B <- diferencia_B + c(-1, 1) * critico_B * ee_B
c(error_estandar = ee_B, t_critico = critico_B,
  limite_inferior = intervalo_manual_B[1],
  limite_superior = intervalo_manual_B[2])

# La comprobación con las funciones de R

# confint() calcula el intervalo de los coeficientes del modelo.
# "seguro" selecciona el coeficiente de interés; level fija la confianza.
intervalo_B <- confint(modelo_B, "seguro", level = 0.95)
intervalo_B

# coef() extrae los coeficientes. ["seguro"] escoge el que tiene ese nombre.
# all.equal() comprueba igualdad numérica admitiendo redondeo.
all.equal(unname(coef(modelo_B)["seguro"]), diferencia_B)
all.equal(as.numeric(intervalo_B), as.numeric(intervalo_manual_B))

# Conclusión del ejemplo B

# 4. Ejemplo C: ahora completáis vosotros

# EJEMPLO C. Estos datos también son inventados.
# Los primeros ocho hogares están sin seguro y los otros ocho, con seguro.
datos_C <- data.frame(
  hogar = 1:16,
  seguro = rep(c(0, 1), each = 8),
  gasto = c(18, 20, 22, 24, 26, 28, 30, 32,
            13, 15, 17, 19, 21, 23, 25, 27)
)
datos_C

# T1–T6: seis expresiones que desarrollar

# T1. Sustituye NA_real_ por la media de gasto del grupo sin seguro.
media_sin_C <- NA_real_

# T2. Sustituye NA_real_ por la media de gasto del grupo con seguro.
media_con_C <- NA_real_

# T3. Calcula con seguro menos sin seguro usando las dos medias anteriores.
diferencia_C <- NA_real_

# T4. Sustituye NULL por lm(...) para gasto ~ seguro en datos_C.
modelo_C <- NULL

# T5. Sustituye NULL por confint(...) para el coeficiente "seguro" al 95%.
intervalo_C <- NULL

# T6. Extrae de summary(modelo_C)$coefficients la fila "seguro"
# y la columna "Std. Error". Se usa ["nombre_fila", "nombre_columna"].
error_estandar_C <- NA_real_

# La salida de vuestro trabajo

# Este bloque solo presenta tus resultados. No completa las tareas.
# is.na() detecta datos pendientes. any() comprueba si queda al menos uno.
if (any(is.na(c(media_sin_C, media_con_C, diferencia_C)))) {
  cat("Completa T1, T2 y T3 para mostrar las medias y su diferencia.\n")
} else {
  print(c(media_sin_seguro = media_sin_C, media_con_seguro = media_con_C,
          diferencia = diferencia_C))
}

# is.null() comprueba si aún no has creado el modelo o el intervalo.
if (is.null(modelo_C) || is.null(intervalo_C) || is.na(error_estandar_C)) {
  cat("Completa T4, T5 y T6 para mostrar el modelo, su EE y el intervalo.\n")
} else {
  print(summary(modelo_C)$coefficients)
  print(intervalo_C)
  print(c(error_estandar = error_estandar_C))
  # Esta comprobación contrasta dos cálculos tuyos, no una solución oculta.
  print(all.equal(unname(coef(modelo_C)["seguro"]), diferencia_C))
}

# La recomendación sobre el programa

# 5. Comprobaciones y siguiente paso

# 6. Apoyo matemático para consultar y repasar
