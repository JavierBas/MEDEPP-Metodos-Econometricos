# Práctica de la sesión 2 · Asignación aleatoria

[Hoja de trabajo para imprimir](Enunciado_HISP.pdf) · [Preparación individual y acceso a Colab](../README.md)

El 19 de enero resolveremos el ejemplo antes-después y empezaremos T1 y T2. Termina en casa las doce expresiones de T1–T5 y la interpretación. T6 es opcional. Trae el cuaderno completo el 26 de enero.

Marco del caso, datos y entrega: [actividad HISP completa](https://github.com/JavierBas/MEDEPP-Metodos-Econometricos/blob/main/practicas/Actividad_HISP.md).

## Bloque 1 Asignación aleatoria

Lectura previa: capítulo 4, pp. 71 a 97, del manual en español de 2017. Recupera el capítulo 3 para discutir los contrafactuales. Correspondencia con el enunciado original: apartados 1, 2 y 3.

En este escenario, las localidades se asignan aleatoriamente al programa. En las localidades asignadas, participan todos los hogares elegibles; en las localidades de comparación no participa ninguno. El resultado es el gasto anual por persona.

1. Antes y después. Selecciona hogares inscritos de localidades con programa: treatment_locality=1 y enrolled=1. Calcula el gasto medio en round=0 y round=1 y la diferencia seguimiento menos baseline. Explica qué otros cambios podrían contribuir a esa diferencia.

2. Inscritos y no inscritos. Selecciona treatment_locality=1 y round=1. Compara el gasto de enrolled=1 y enrolled=0. ¿Qué diferencia en la forma de entrar al programa puede afectar a la interpretación causal?

3. Situación inicial. Selecciona eligible=1 y round=0. Compara el gasto, hhsize y dirtfloor entre localidades asignadas al programa y de comparación. Describe el balance y explica qué permite y qué no permite concluir esta comprobación.

4. Estimación experimental. Selecciona eligible=1 y round=1. Estima la diferencia de gasto entre treatment_locality=1 y treatment_locality=0 mediante medias y regresión simple. Añade después el conjunto de controles del manual. Presenta el efecto, su error estándar agrupado y su intervalo de confianza del 95 %.

5. Interpretación y recomendación. Compara las tres estimaciones. Explica qué contrafactual utiliza cada una y cuál defenderías para interpretar causalmente el resultado bajo el escenario descrito. Identifica la población de referencia y razona qué aporta la estimación al criterio de reducción de 10 dólares, teniendo en cuenta su incertidumbre.

### Resultados para presentar

Entrega el cuaderno ejecutado con los nombres, las respuestas, una tabla de las tres comparaciones con y sin controles, el gráfico y la recomendación. Separa el cambio observado, la estimación causal defendida y la recomendación de política.

### Conclusión sobre el programa de salud

Cierra el bloque con una recomendación de 150–200 palabras: efecto e incertidumbre, población, supuesto causal, criterio de 10 dólares y decisión sobre HISP. Utiliza la [guía común de conclusiones](Guia_conclusiones_HISP.md).
