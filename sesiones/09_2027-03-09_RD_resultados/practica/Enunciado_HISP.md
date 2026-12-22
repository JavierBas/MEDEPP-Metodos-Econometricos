# Práctica de la sesión 09: Regresión discontinua: resultados

Marco del caso, datos y entrega: [actividad HISP completa](https://github.com/JavierBas/MEDEPP-Metodos-Econometricos/blob/main/practicas/Actividad_HISP.md).

## Bloque 4 Regresión discontinua

Lectura previa: capítulo 6, pp. 125 a 141. Correspondencia con el enunciado original: apartado 7. La práctica se centra en sharp RD; la lectura permite reconocer también la variante fuzzy.

Vuelve al escenario principal y selecciona treatment_locality=1. Los hogares con poverty_index menor o igual a 58 son elegibles y participan. La comparación de interés se sitúa alrededor de ese umbral.

1. Distribución del índice. Con round=0, representa la distribución de poverty_index y marca el valor 58. Describe qué observas cerca del corte y qué límites tiene un gráfico para valorar una posible manipulación del índice.

2. Regla de participación. Representa o tabula enrolled a ambos lados de 58. Explica si la regla observada corresponde a un diseño sharp o fuzzy y por qué.

3. Resultado alrededor del corte. Con round=1, representa el gasto frente al índice. Para replicar el análisis del manual utiliza todos los hogares de localidades con programa en seguimiento, sin restringir el rango del índice. Indica el número de hogares a cada lado de 58. Conserva esa muestra al estimar el modelo.

4. Estimación. Centra poverty_index en 58 y estima una regresión lineal con pendientes diferentes a cada lado y eligible como indicador de tratamiento. Repite con los controles del manual. Identifica el salto y su intervalo del 95 %. Reproduce los errores convencionales del script de referencia e identifica su supuesto de varianza. No se pide una estimación fuzzy.

5. Supuestos y alcance. Explica qué debe ser continuo en ausencia del programa y qué cambio justo en 58 amenazaría el diseño. Discute también la forma funcional utilizada al ajustar rectas con todo el rango del índice. Describe el significado local del efecto en el umbral y qué necesitarías para extrapolarlo a hogares alejados de él.

6. Conclusión. Formula una recomendación que distinga el resultado local, su incertidumbre y las limitaciones para valorar una expansión nacional. Señala una comprobación adicional que te gustaría realizar con más tiempo o información.

### Resultados para presentar

Gráfico del índice, comprobación de la regla de asignación, gráfico del gasto y tabla de los dos modelos. La exposición debe explicar el significado local de la estimación y el papel de la especificación funcional.

Fuentes: enunciado HISP del curso y Gertler, Martínez, Premand, Rawlings y Vermeersch (2017), La evaluación de impacto en la práctica, segunda edición, Banco Mundial y BID, CC BY 3.0 IGO. Adaptación docente para MEDEPP; las modificaciones no han sido refrendadas por esas instituciones.

### Conclusión sobre el programa de salud

Cierra el bloque con una recomendación de 150–200 palabras: efecto e incertidumbre, población, supuesto causal, criterio de 10 dólares y decisión sobre HISP. Utiliza la [guía común de conclusiones](Guia_conclusiones_HISP.md).
