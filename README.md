# Métodos Econométricos · MEDEPP

Materiales de la edición 2026–2027 para estudiar evaluación de impacto mediante el caso HISP, un programa docente de subsidio de seguro de salud.

Trabajaremos con R en Google Colab. Las prácticas combinan fundamentos matemáticos y estadísticos, estimación y conclusiones sobre el programa de salud.

## Materiales por sesión

Consulta el [índice de las diez sesiones](sesiones/README.md). En cada carpeta encontrarás los materiales disponibles y el estado de la presentación PDF y la práctica.

## Empezar

Para la primera clase, abre los [materiales de fundamentos](sesiones/01_2027-01-12_Fundamentos/README.md): las dos presentaciones revisadas, la hoja de trabajo de clase y el notebook R con seis expresiones que completar. Los datos de esos ejemplos son didácticos.

Para la segunda clase, consulta la [hoja de trabajo de asignación aleatoria](sesiones/02_2027-01-19_Asignacion_aleatoria_metodo/practica/Enunciado_HISP.pdf) y prepara las [dos preguntas del capítulo 4](sesiones/02_2027-01-19_Asignacion_aleatoria_metodo/README.md). En clase sortearemos tres ofertas entre siete localidades y empezaremos la práctica de HISP.

1. Lee el [enunciado de la actividad HISP](practicas/Actividad_HISP.md).
2. Abre el [notebook de asignación aleatoria en Colab](https://colab.research.google.com/github/JavierBas/MEDEPP-Metodos-Econometricos/blob/main/notebooks/01_Asignacion_aleatoria/HISP_01_asignacion_aleatoria_ALUMNOS.ipynb).
3. Guarda una copia en tu Drive, comprueba que el entorno es R y ejecuta las celdas desde el principio.
4. Completa los cálculos y redacta una conclusión siguiendo la [guía de evaluación del programa](guia/Conclusiones_sobre_el_programa_HISP.md).

El notebook descarga los datos necesarios y prepara los paquetes. No necesitas instalar R en tu ordenador.

Para el 26 de enero, trae tu copia entregada y consulta la [guía de defensa y ficha individual](sesiones/03_2027-01-26_Asignacion_aleatoria_resultados/practica/Defensa_HISP.pdf). En la [sesión de resultados](sesiones/03_2027-01-26_Asignacion_aleatoria_resultados/README.md) defenderemos la evaluación de HISP y discutiremos si conviene ampliarlo.

## Bloques

| Bloque | Lectura del manual | Material disponible |
|---|---|---|
| Fundamentos | Capítulo 3 | [Dos PDF revisados, ejemplos, notebook y script R](sesiones/01_2027-01-12_Fundamentos/README.md). |
| Asignación aleatoria | Capítulo 4 | [Presentación en PDF](sesiones/02_2027-01-19_Asignacion_aleatoria_metodo/presentacion/Asignacion_aleatoria.pdf) · [Notebook del alumno](notebooks/01_Asignacion_aleatoria/HISP_01_asignacion_aleatoria_ALUMNOS.ipynb) · [Abrir en Colab](https://colab.research.google.com/github/JavierBas/MEDEPP-Metodos-Econometricos/blob/main/notebooks/01_Asignacion_aleatoria/HISP_01_asignacion_aleatoria_ALUMNOS.ipynb). [Hoja de trabajo y lectura](sesiones/02_2027-01-19_Asignacion_aleatoria_metodo/README.md). |
| Diferencias en diferencias | Capítulo 7 | Enunciado; notebook pendiente. |
| Variables instrumentales | Capítulo 5 | Enunciado; notebook pendiente. |
| Regresión discontinua | Capítulo 6 | Enunciado; notebook pendiente. |

Consulta las [fuentes y el manual en español](fuentes/README.md).

## Cómo trabajaremos

Todos preparan el capítulo y responden las preguntas individuales. Un estudiante o pareja presenta la metodología; después se desarrolla formalmente y se empieza la práctica en clase. La práctica se termina en casa antes de la sesión de presentación, discusión y quiz individual.

Las prácticas pueden realizarse en pareja. Ambos integrantes deben poder explicar el diseño, los cálculos y la recomendación sobre HISP.

## GitHub y Moodle

Este repositorio reúne los materiales y permite abrir los notebooks desde Colab. Moodle seguirá siendo la referencia para instrucciones de entrega, plazos y calificaciones.

Guarda tu trabajo en una copia propia. Las soluciones docentes se distribuirán cuando corresponda.

## Qué programa el alumno

En fundamentos hay seis expresiones que completar, además de la interpretación del programa de salud.

El notebook de asignación aleatoria distingue código suministrado y tareas T1–T6. Debes escribir doce expresiones principales: seis cálculos de medias o diferencias, cuatro llamadas de regresión y los dos límites de un intervalo. El contraste del umbral es opcional. Las funciones auxiliares se proporcionan comentadas y no se piden como ejercicio de programación.

[Script R del alumno](notebooks/01_Asignacion_aleatoria/HISP_01_asignacion_aleatoria_ALUMNOS.R).

## Comprobación del cuaderno

El cuaderno se ejecutó completo en R local y reproduce los análisis de referencia del manual. La comprobación dentro de una sesión autenticada de Colab sigue pendiente. Los enlaces permiten abrir el archivo preparado para R; antes de utilizarlo en clase se completará esa comprobación.

[Instrucciones para trabajar en Colab](guia/Como_trabajar_en_Colab.md).
