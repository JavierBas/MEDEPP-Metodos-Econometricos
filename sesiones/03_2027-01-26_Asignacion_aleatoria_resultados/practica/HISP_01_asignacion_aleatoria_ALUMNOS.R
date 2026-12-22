# HISP · Asignación aleatoria · ALUMNOS

# Generado del notebook del mismo nombre. Las fórmulas y la explicación completa están en el notebook.

# Ejecutar desde el principio. En la versión del alumno, completar T1–T5; T6 es opcional.

# Esta opción presenta tablas de texto cuando se ejecuta con Rscript o en RStudio.

options(hisp.tablas_html = FALSE)

# HISP · 01 · Asignación aleatoria

# 0. Cómo trabajar en Colab

# Tu trabajo de programación

# 1. Lectura y preparación individual

# 1.1. Sorteo en clase con siete localidades ficticias

# EJEMPLO FICTICIO. Cada letra representa una localidad del mismo tamaño.
# Teclea las tres letras que han salido en el sorteo. A, B y C son un ejemplo.
elegidas <- c("A", "B", "C")
# El nombre de cada número indica a qué localidad pertenece el gasto.
sin_programa <- c(A = 8, B = 10, C = 12, D = 14, E = 16, F = 18, G = 20)
# names() lee las letras. %in% devuelve TRUE para las tres que hemos elegido.
asignada <- names(sin_programa) %in% elegidas
# Comprobamos que hay tres letras distintas y válidas.
stopifnot(length(elegidas) == 3, sum(asignada) == 3)
# Restar 4 cuando la localidad recibe el programa imita el efecto supuesto.
observado <- sin_programa - 4 * asignada
# Los corchetes filtran localidades. !asignada selecciona las otras cuatro.
brecha_inicial <- mean(sin_programa[asignada]) - mean(sin_programa[!asignada])
brecha_final <- mean(observado[asignada]) - mean(observado[!asignada])
cat("Diferencia inicial:", brecha_inicial, "  Diferencia final:", brecha_final, "\n")

# Comprobación suministrada. combn() enumera todos los grupos de tres.
# Cada columna es un sorteo. colMeans() obtiene la media de cada terna.
ternas <- combn(sin_programa, 3)
media_tratadas <- colMeans(ternas) - 4
# Quitamos del total las tres elegidas y dividimos entre los cuatro controles.
media_controles <- (sum(sin_programa) - colSums(ternas)) / 4
efectos_sorteo <- media_tratadas - media_controles
cat("Sorteos posibles:", length(efectos_sorteo),
    "  Promedio de las diferencias finales:", mean(efectos_sorteo), "\n")

# 2. El caso, la pregunta y las variables

# 2.1. Preparar R

# PREPARACIÓN SUMINISTRADA: ejecuta esta celda, no tienes que programarla.
# options() fija el repositorio de paquetes, la espera de descarga y la presentación.
options(repos = c(CRAN = "https://cloud.r-project.org"),
        timeout = 300, digits = 7, width = 110,
        repr.plot.width = 9, repr.plot.height = 5.2,
        jupyter.plot_mimetypes = "image/png")

# haven permite leer los datos de Stata; sandwich calcula varianzas agrupadas.
paquetes <- c("haven", "sandwich")
# Recorremos los dos nombres. Instalamos un paquete solo si todavía no está disponible.
for (paquete in paquetes) {
  if (!requireNamespace(paquete, quietly = TRUE)) {
    install.packages(paquete, quiet = TRUE)
  }
}
# library() deja disponibles las funciones de esos paquetes durante esta sesión.
library(haven)
library(sandwich)
cat("Preparado:", R.version.string, "\n")

# 2.2. Cargar los datos de referencia

# DATOS SUMINISTRADOS: mismo archivo y mismos controles que el manual.
# La dirección fija una versión de los datos para que todos trabajemos con la misma base.
url_datos <- "https://raw.githubusercontent.com/worldbank/r-econ-visual-library/0e00ba66e0fabd7a5db65e191963730f2b0b7308/Library/Data/evaluation.dta"
# tempdir() es una carpeta temporal; file.path() construye la ruta al archivo.
archivo_datos <- file.path(tempdir(), "evaluation.dta")
# Descargamos el archivo; mode="wb" conserva sus bytes originales.
download.file(url_datos, archivo_datos, mode = "wb", quiet = TRUE)
# Comprobamos la identidad del archivo. Si no coincide, se detiene la ejecución.
stopifnot(unname(tools::md5sum(archivo_datos)) == "6271f34e00909ca69176f9584ece6843")
# read_dta() lee Stata; as.data.frame() crea la tabla de datos que usaremos en R.
datos <- as.data.frame(haven::read_dta(archivo_datos))

# c() crea un vector con los once nombres de controles del script del libro.
controles <- c("age_hh", "age_sp", "educ_hh", "educ_sp", "female_hh",
              "indigenous", "hhsize", "dirtfloor", "bathroom", "land",
              "hospital_distance")

# Verificamos filas, clave hogar-periodo y ausencia de valores perdidos relevantes.
stopifnot(nrow(datos) == 19827,
          !anyDuplicated(datos[c("household_identifier", "round")]),
          !anyNA(datos[c("health_expenditures", "round", "enrolled", "eligible",
                         "treatment_locality", "locality_identifier", controles)]))
cat("Datos cargados:", nrow(datos), "observaciones hogar-periodo;",
    length(unique(datos$household_identifier)), "hogares;",
    length(unique(datos$locality_identifier)), "localidades.\n")

# 2.3. Funciones de apoyo suministradas

# FUNCIÓN SUMINISTRADA: mostrar(tabla, decimales = 4)
# Entrada: una tabla (data.frame) y el número de decimales que queremos ver.
# Salida: una tabla legible en pantalla. No modifica los datos de la tabla original.
# Ejemplo: mostrar(res_ad) presenta los resultados del ejemplo antes-después.
mostrar <- function(tabla, decimales = 4) {
  t <- tabla  # Trabajamos sobre una copia para conservar los valores originales.
  # seq_along(t) genera las posiciones de las columnas: 1, 2, 3...
  for (j in seq_along(t)) {
    # t[[j]] selecciona la columna j; solo formateamos las columnas numéricas.
    if (is.numeric(t[[j]])) {
      # Los tamaños de muestra y los grados de libertad se muestran sin decimales.
      es_recuento <- names(t)[j] %in%
        c("N", "localidades", "n0", "n1", "gl", "Hogares", "Freq")
      cifras <- if (es_recuento) 0 else decimales
      # is.na() detecta tareas sin completar. formatC() solo cambia su aspecto.
      t[[j]] <- ifelse(is.na(t[[j]]), "pendiente",
                      formatC(t[[j]], format = "f", digits = cifras))
    }
  }

  # El resto de esta función se ocupa solo de dibujar la tabla en el notebook.
  # HTML es un formato de presentación: no interviene en la econometría.
  if (requireNamespace("IRdisplay", quietly = TRUE) &&
      isTRUE(getOption("hisp.tablas_html", TRUE))) {
    # Esta pequeña función evita interpretar signos del texto como etiquetas HTML.
    escapar <- function(x) {
      x <- gsub("&", "&amp;", as.character(x), fixed = TRUE)
      x <- gsub("<", "&lt;", x, fixed = TRUE)
      gsub(">", "&gt;", x, fixed = TRUE)
    }
    # paste0() une fragmentos de texto. cab contiene los nombres de las columnas.
    cab <- paste0("<th>", escapar(names(t)), "</th>", collapse = "")
    # apply(..., 1, ...) recorre las filas para crear una fila visual por observación.
    filas <- apply(as.matrix(t), 1, function(x)
      paste0("<tr><td>", paste(escapar(x), collapse = "</td><td>"), "</td></tr>"))
    IRdisplay::display_html(paste0(
      "<div style='overflow-x:auto'><table style='border-collapse:collapse;font-size:14px'>",
      "<thead><tr>", cab, "</tr></thead><tbody>",
      paste(filas, collapse = ""), "</tbody></table></div>"))
  } else {
    # Cuando se usa el script .R fuera de un notebook, imprimimos una tabla de texto.
    print(t, row.names = FALSE)
  }
}

# FUNCIÓN SUMINISTRADA: comparar_medias(muestra, variable, grupo)
# Entradas:
#   muestra: filas de la base que pertenecen al ejercicio;
#   variable: nombre de la variable cuyo promedio comparamos, entre comillas;
#   grupo: nombre de la variable binaria que identifica los grupos 0 y 1.
# Devuelve UNA FILA con medias, diferencia 1-0, prueba t e intervalo del 95 %.
comparar_medias <- function(muestra, variable, grupo) {
  # muestra[[variable]] selecciona una columna por su nombre.
  # Los corchetes [...] conservan solo los valores del grupo indicado.
  y0 <- muestra[[variable]][muestra[[grupo]] == 0]
  y1 <- muestra[[variable]][muestra[[grupo]] == 1]

  # Comparamos la media del grupo 1 con la del grupo 0.
  # var.equal=TRUE reproduce la prueba de varianzas iguales del script de Stata.
  # paired=FALSE conserva su comparación de dos muestras sin emparejar.
  # Esta prueba no ajusta la dependencia entre hogares de una misma localidad.
  prueba <- t.test(y1, y0, var.equal = TRUE, paired = FALSE)

  # data.frame() reúne los resultados en una tabla.
  # length() cuenta observaciones; mean() calcula la media.
  # prueba$... recupera un resultado guardado por t.test().
  # unname() retira su etiqueta, sin cambiar el valor numérico.
  data.frame(variable = variable, n0 = length(y0), n1 = length(y1),
             media0 = mean(y0), media1 = mean(y1),
             diferencia = mean(y1) - mean(y0),
             ee = unname(prueba$stderr), t = unname(prueba$statistic),
             gl = unname(prueba$parameter), p = prueba$p.value,
             # El primer y segundo elementos de conf.int son sus dos límites.
             li95 = prueba$conf.int[1], ls95 = prueba$conf.int[2])
}

# FUNCIÓN SUMINISTRADA: resultado_agrupado(modelo, muestra, termino, nombre)
# Entradas:
#   modelo: una regresión ya estimada con lm();
#   muestra: las mismas filas y en el mismo orden que se usaron en esa regresión;
#   termino: nombre del coeficiente que queremos interpretar, entre comillas;
#   nombre: etiqueta que aparecerá en la tabla.
# Devuelve UNA FILA con efecto, error agrupado, prueba e intervalo del 95 %.
resultado_agrupado <- function(modelo, muestra, termino, nombre) {
  # nobs() cuenta las observaciones realmente utilizadas.
  # Interrumpimos el cálculo si lm() ha descartado filas silenciosamente.
  stopifnot(nobs(modelo) == nrow(muestra))
  G <- length(unique(muestra$locality_identifier))  # Número de localidades distintas.

  # vcovCL() calcula la matriz de varianzas-covarianzas agrupada por localidad.
  # sandwich:: indica el paquete al que pertenece esta función.
  # HC1 y cadjust conservan los ajustes de la regresión del manual en Stata.
  # La diagonal de esta matriz contiene varianzas de los coeficientes.
  V <- sandwich::vcovCL(modelo, cluster = muestra$locality_identifier,
                        type = "HC1", cadjust = TRUE)

  b <- unname(coef(modelo)[termino])  # Extraemos el coeficiente de interés.
  ee <- sqrt(V[termino, termino])    # Su error estándar es la raíz de su varianza.
  gl <- G - 1                       # Grados de libertad de la inferencia agrupada.
  t <- b / ee                       # Estadístico para contrastar efecto igual a cero.

  # pt() es la distribución acumulada de Student; calculamos un p bilateral.
  # qt(0.975, gl) da el valor crítico del intervalo bilateral del 95 %.
  data.frame(modelo = nombre, N = nobs(modelo), localidades = G,
             efecto = b, ee = ee, gl = gl, t = t,
             p = 2 * pt(-abs(t), df = gl),
             li95 = b - qt(0.975, gl) * ee,
             ls95 = b + qt(0.975, gl) * ee)
}
cat("Funciones de apoyo preparadas.\n")

# 2.4. Reconocer la base

# CÓDIGO SUMINISTRADO: table() cuenta combinaciones de periodo, asignación y elegibilidad.
# as.data.frame() convierte esos recuentos en una tabla; names() cambia los títulos.
tabla_muestra <- as.data.frame(with(datos, table(round, treatment_locality, eligible)))
names(tabla_muestra) <- c("Periodo", "Localidad_con_programa", "Elegible", "Hogares")
mostrar(tabla_muestra, 0)

# 3. Fundamento de la asignación aleatoria

# 3.1. Por qué la diferencia de medias coincide con MCO

# 3.2. De la estimación al intervalo de confianza

# 4. Ejemplo guiado: antes y después

# EJEMPLO TRABAJADO: == compara valores y & exige las dos condiciones a la vez.
muestra_ad <- subset(datos, treatment_locality == 1 & enrolled == 1)
# Aplicamos la función de medias a round: 1 es seguimiento y 0 es línea de base.
medias_ad <- comparar_medias(muestra_ad, "health_expenditures", "round")
mostrar(medias_ad[c("n0", "n1", "media0", "media1", "diferencia", "ee", "t", "gl")])

# EJEMPLO TRABAJADO: lm(Y ~ B, data=...) estima MCO con constante por defecto.
# En este caso, su pendiente coincide con la diferencia seguimiento menos línea de base.
modelo_ad_simple <- lm(health_expenditures ~ round, data = muestra_ad)
# reformulate() construye Y ~ round + los once controles a partir de sus nombres.
modelo_ad_controles <- lm(reformulate(c("round", controles), "health_expenditures"),
                         data = muestra_ad)
# Cada llamada extrae el coeficiente de round con su error agrupado.
# rbind() apila las dos filas para poder comparar las especificaciones.
res_ad <- rbind(
  resultado_agrupado(modelo_ad_simple, muestra_ad, "round", "Antes-después: simple"),
  resultado_agrupado(modelo_ad_controles, muestra_ad, "round", "Antes-después: controles"))
mostrar(res_ad[c("modelo", "N", "localidades", "efecto", "ee", "li95", "ls95")])
# Comprobamos la identidad de medias y MCO, permitiendo solo redondeo numérico.
stopifnot(abs(coef(modelo_ad_simple)["round"] - medias_ad$diferencia) < 1e-10)

# 5. Inscritos y no inscritos

# T1 · TU TURNO: calcula medias y diferencia dentro de la muestra suministrada.
# subset() conserva las localidades con programa en seguimiento.
muestra_in <- subset(datos, treatment_locality == 1 & round == 1)

# Sustituye NA_real_ por las dos medias y su diferencia.
# Ejemplo de sintaxis: mean(tabla$variable[tabla$grupo == 1])
media_inscritos <- NA_real_
media_no_inscritos <- NA_real_
diferencia_in <- NA_real_

mostrar(data.frame(Inscritos = media_inscritos, No_inscritos = media_no_inscritos,
                   Diferencia = diferencia_in))

# T2 · Escribe las dos llamadas a lm(). Deja res_in <- NULL como está.
# En la regresión simple, Y es health_expenditures y B es enrolled.
# Con controles, usa reformulate(c("enrolled", controles), "health_expenditures").
modelo_in_simple <- NULL
modelo_in_controles <- NULL
res_in <- NULL

# El bloque siguiente está suministrado: solo se ejecuta cuando hayas creado los dos modelos.
# NULL significa "objeto todavía no definido". res_in se rellenará automáticamente.
if (!is.null(modelo_in_simple) && !is.null(modelo_in_controles)) {
  medias_in <- comparar_medias(muestra_in, "health_expenditures", "enrolled")
  res_in <- rbind(
    resultado_agrupado(modelo_in_simple, muestra_in, "enrolled", "Inscritos: simple"),
    resultado_agrupado(modelo_in_controles, muestra_in, "enrolled", "Inscritos: controles"))
  mostrar(medias_in[c("n0", "n1", "media0", "media1", "diferencia", "ee", "t")])
  mostrar(res_in[c("modelo", "N", "localidades", "efecto", "ee", "li95", "ls95")])
} else cat("Pendiente: completa las dos regresiones de inscritos y no inscritos.\n")

# 6. Balance en la línea de base

# EJEMPLO SUMINISTRADO: repetimos el mismo cálculo para el gasto y los once controles.
# subset() conserva únicamente hogares elegibles en la línea de base.
muestra_base <- subset(datos, eligible == 1 & round == 0)
variables_balance <- c("health_expenditures", controles)
balance <- data.frame()  # Tabla inicialmente vacía.

# El bucle repite comparar_medias() para cada nombre de variable.
for (v in variables_balance) {
  resultado_variable <- comparar_medias(muestra_base, v, "treatment_locality")
  # rbind() añade una fila, manteniendo las mismas columnas.
  balance <- rbind(balance, resultado_variable)
}
# Elegimos las columnas que queremos presentar.
mostrar(balance[c("variable", "n0", "n1", "media0", "media1", "diferencia", "t", "p")])

# 7. Estimación experimental

# T3 · TU TURNO: calcula las medias experimentales y su diferencia.
# Esta muestra contiene elegibles de ambos grupos de asignación, solo en seguimiento.
muestra_rct <- subset(datos, eligible == 1 & round == 1)
cat("Hogares elegibles en seguimiento:", nrow(muestra_rct),
    "; localidades:", length(unique(muestra_rct$locality_identifier)), "\n")
mostrar(as.data.frame(with(muestra_rct, table(treatment_locality, enrolled))), 0)

# Sustituye los NA_real_. El grupo 1 es asignación al programa.
media_tratamiento <- NA_real_
media_comparacion <- NA_real_
efecto_medias <- NA_real_

mostrar(data.frame(Tratamiento = media_tratamiento, Comparacion = media_comparacion,
                   Efecto = efecto_medias))

# T4 · Completa las dos regresiones. Deja res_rct <- NULL como está.
# Simple: health_expenditures ~ treatment_locality.
# Con controles: reformulate(c("treatment_locality", controles), "health_expenditures").
modelo_rct_simple <- NULL
modelo_rct_controles <- NULL
res_rct <- NULL

# Esta parte de presentación y comprobación está suministrada.
if (!is.null(modelo_rct_simple) && !is.null(modelo_rct_controles)) {
  medias_rct <- comparar_medias(muestra_rct, "health_expenditures", "treatment_locality")
  res_rct <- rbind(
    resultado_agrupado(modelo_rct_simple, muestra_rct, "treatment_locality", "RCT: simple"),
    resultado_agrupado(modelo_rct_controles, muestra_rct, "treatment_locality", "RCT: controles"))
  mostrar(medias_rct[c("n0", "n1", "media0", "media1", "diferencia", "ee", "t")])
  mostrar(res_rct[c("modelo", "N", "localidades", "efecto", "ee", "li95", "ls95")])
  if (!is.na(efecto_medias))
    cat("Diferencia entre MCO simple y cálculo de medias:",
        unname(coef(modelo_rct_simple)["treatment_locality"]) - efecto_medias, "\n")
} else cat("Pendiente: completa las dos regresiones experimentales.\n")

# 7.1. T5 · Calcular el intervalo del efecto por ti mismo

# T5 · TU TURNO: calcula los dos límites, no copies los números impresos.
# Inicialización suministrada. Cambia únicamente las dos líneas dentro de if.
ic_inferior_rct <- ic_superior_rct <- NA_real_

if (!is.null(res_rct)) {
  # [1] selecciona el modelo simple, que ocupa la primera fila.
  efecto_simple <- res_rct$efecto[1]
  error_simple <- res_rct$ee[1]
  valor_critico <- qt(0.975, df = res_rct$gl[1])

  # Escribe tus expresiones AQUÍ, sustituyendo los NA_real_ de estas dos líneas.
  ic_inferior_rct <- NA_real_
  ic_superior_rct <- NA_real_
  mostrar(data.frame(Limite_inferior = ic_inferior_rct,
                     Limite_superior = ic_superior_rct))
} else cat("Completa primero T4 para disponer del modelo experimental.\n")

# Comprobación antes de interpretar

# COMPROBACIÓN SUMINISTRADA. No escribas las respuestas en esta celda.
# isTRUE(all.equal(...)) admite pequeñas diferencias de redondeo.
# Comparamos cada cálculo manual con las tablas generadas por tus modelos.
if (is.null(res_in) || is.null(res_rct)) {
  cat("Completa primero los modelos de T2 y T4.\n")
} else {
  # c() reúne las cantidades que queremos contrastar en el mismo orden.
  paso1 <- isTRUE(all.equal(c(media_inscritos, media_no_inscritos, diferencia_in),
                            c(medias_in$media1, medias_in$media0, res_in$efecto[1])))
  paso3 <- isTRUE(all.equal(c(media_tratamiento, media_comparacion, efecto_medias),
                            c(medias_rct$media1, medias_rct$media0, res_rct$efecto[1])))
  paso5 <- isTRUE(all.equal(c(ic_inferior_rct, ic_superior_rct),
                            c(res_rct$li95[1], res_rct$ls95[1])))
  # setequal() comprueba que están todos los regresores, en cualquier orden.
  # attr(terms(...), "term.labels") recupera sus nombres en la fórmula.
  paso2 <- setequal(attr(terms(modelo_in_simple), "term.labels"), "enrolled") &&
    setequal(attr(terms(modelo_in_controles), "term.labels"), c("enrolled", controles))
  paso4 <- setequal(attr(terms(modelo_rct_simple), "term.labels"), "treatment_locality") &&
    setequal(attr(terms(modelo_rct_controles), "term.labels"), c("treatment_locality", controles))
  # Si algo no coincide, vuelve a la tarea correspondiente y ejecuta desde allí.
  correcto <- c(paso1, paso2, paso3, paso4, paso5)
  print(data.frame(Tarea = paste0("T", 1:5), Coincide = ifelse(correcto, "Sí", "Revisar")))
}

# 8. Comparar resultados y formular una recomendación

# TABLA SUMINISTRADA: reunimos resultados ya calculados; no estimamos un nuevo modelo.
if (!is.null(res_in) && !is.null(res_rct)) {
  comparacion <- rbind(res_ad, res_in, res_rct)
  mostrar(comparacion[c("modelo", "N", "localidades", "efecto", "ee", "li95", "ls95")])
} else cat("Pendiente: completa inscritos/no inscritos y la estimación experimental.\n")

# 8.1. Ver el efecto experimental y su incertidumbre

# GRÁFICO SUMINISTRADO: se dibuja cuando los modelos de T4 están completados.
if (!is.null(res_rct)) {
  # Guardamos las opciones gráficas y reservamos margen para los rótulos.
  op <- par(mar = c(6.5, 8.5, 3.5, 1), bg = "white", fg = "#183449")
  limites <- range(c(res_rct$li95, res_rct$ls95, -10))
  plot(res_rct$efecto, c(2, 1), xlim = limites + c(-0.15, 0.15),
       ylim = c(0.5, 2.5), yaxt = "n", pch = c(16, 17), col = "#185B83",
       xlab = "Efecto sobre el gasto anual por persona (dólares)",
       ylab = "", main = "HISP: efecto experimental e IC del 95 %")
  axis(2, at = c(2, 1), labels = c("Sin controles", "Once controles"), las = 1)
  # La línea vertical señala el criterio de 10 dólares (efecto = -10).
  abline(v = -10, lty = 2, col = "#9A4D10")
  # Las líneas horizontales son los intervalos; los puntos son las estimaciones.
  segments(res_rct$li95, c(2, 1), res_rct$ls95, c(2, 1), lwd = 2, col = "#185B83")
  points(res_rct$efecto, c(2, 1), pch = c(16, 17), col = "#185B83", cex = 1.2)
  mtext("Elegibles en seguimiento. IC agrupados por localidad. Línea discontinua en -10 USD.", side = 1,
        line = 5.0, cex = 0.8)
  par(op)
} else cat("Pendiente: estima los dos modelos experimentales para ver el gráfico.\n")

# 8.2. T6 · Ampliación opcional sobre el umbral de 10 dólares

# La ampliación contrasta una reducción superior a 10, no simplemente un efecto distinto de cero.
# T6 · TU TURNO (opcional): completa el contraste del umbral para el modelo experimental simple.
# Usa res_rct$efecto[1], res_rct$ee[1] y res_rct$gl[1].
t_umbral <- NA_real_
p_umbral <- NA_real_
mostrar(data.frame(t_umbral = t_umbral, p_unilateral = p_umbral))

# 9. Preparar la presentación y la entrega

# 10. Fuentes y correspondencia con el manual
