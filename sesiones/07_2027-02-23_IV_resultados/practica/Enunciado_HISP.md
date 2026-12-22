# Práctica de la sesión 07: Variables instrumentales: resultados

Marco del caso, datos y entrega: [actividad HISP completa](https://github.com/JavierBas/MEDEPP-Metodos-Econometricos/blob/main/practicas/Actividad_HISP.md).

## Bloque 3 Variables instrumentales

Lectura previa: capítulo 5, pp. 99 a 123. Correspondencia con el enunciado original: apartado 4, con reducción de los contrastes y modelos solicitados.

Este bloque plantea un escenario alternativo: la participación es voluntaria y una campaña aleatoria anima a inscribirse. Trabaja con round=1, promotion_locality y enrolled_rp. Usa la muestra completa de seguimiento y comienza desde el archivo original. La promoción es la asignación aleatoria; la inscripción es una decisión del hogar.

1. Primera etapa. Calcula la proporción de hogares inscritos según haya o no promoción y la diferencia entre ambas proporciones. Interpreta qué indica ese resultado sobre la relevancia de la promoción como instrumento.

2. Efecto de la promoción. Estima la diferencia de gasto entre hogares de localidades con y sin promoción (ITT), con su intervalo de confianza. Explica qué intervención mide esa diferencia.

3. Comparación de participantes. Estima una regresión simple del gasto sobre enrolled_rp. Explica por qué la decisión voluntaria de participar puede comprometer la interpretación causal de su coeficiente.

4. Supuestos del instrumento. Discute la asignación aleatoria, la relevancia, la exclusión y la monotonicidad en este caso. Propón una vía por la que la promoción podría afectar al gasto sin cambiar la inscripción. Razona qué supuesto resultaría afectado.

5. Cálculo de Wald. Obtén el cociente entre el ITT y la diferencia en participación de la primera etapa. Interpreta el resultado y describe en lenguaje del programa qué hogares son los compliers. ¿Qué dificultades surgirían con una primera etapa casi nula?

6. Estimación por IV. Reproduce el cálculo de Wald mediante 2SLS con promotion_locality como instrumento de enrolled_rp. Estima después el modelo con los controles del manual. Usa la inferencia convencional del script de referencia. Identifica su supuesto sobre los errores y mantén etiquetada cualquier estimación adicional con otra inferencia.

7. Alcance de la conclusión. Compara la estimación ingenua, el ITT y el LATE. Explica por qué responden a preguntas distintas. ¿Qué aporta el resultado a la decisión de ampliar HISP y qué necesitarías para extrapolarlo a todos los hogares pobres?

### Resultados para presentar

Una tabla con participación por promoción, ITT, regresión ingenua e IV sin y con controles; el cálculo de Wald; y una explicación de los supuestos y de la población a la que se refiere el LATE. No se piden contrastes formales de endogeneidad o sobreidentificación.

### Conclusión sobre el programa de salud

Cierra el bloque con una recomendación de 150–200 palabras: efecto e incertidumbre, población, supuesto causal, criterio de 10 dólares y decisión sobre HISP. Utiliza la [guía común de conclusiones](Guia_conclusiones_HISP.md).
