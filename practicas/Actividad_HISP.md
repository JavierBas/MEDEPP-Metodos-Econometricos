# Evaluación del programa HISP

MEDEPP · Métodos Econométricos · Curso 2026 2027

Esta actividad estudia el efecto de un subsidio de seguro de salud sobre el gasto sanitario de los hogares. Se trabajará con cuatro estrategias: asignación aleatoria, diferencias en diferencias, variables instrumentales y regresión discontinua.

## El programa y la decisión de política

HISP es un caso docente ficticio inspirado en evaluaciones reales. El programa subsidia un seguro de atención primaria y medicamentos para hogares rurales pobres. El gobierno estudia ampliarlo y fija como criterio una reducción media del gasto directo anual de al menos 10 dólares por persona respecto de la situación sin programa.

La recomendación debe tener en cuenta el diseño, la población estudiada y la incertidumbre. Una reducción del gasto directo no mide por sí sola una mejora de la salud ni demuestra que el resultado pueda trasladarse a todo el país.

## Datos y variables

El notebook descarga evaluation.dta desde el repositorio del Banco Mundial. Este archivo contiene observaciones de hogares en baseline (round=0) y seguimiento (round=1). La unidad es un hogar en un periodo. La versión de referencia incluye un hogar observado solo en seguimiento; comprueba el número de hogares y observaciones de cada muestra. La descripción de variables acompaña a los datos.

| Variable | Significado |

| --- | --- |

| health_expenditures | Gasto directo anual en salud, por persona, en dólares. |

| household_identifier / locality_identifier | Identificadores del hogar y de su localidad. |

| treatment_locality / eligible | Localidad asignada al programa y hogar que cumple la regla de elegibilidad. |

| enrolled | Clasifica los hogares según su inscripción en el escenario principal. En baseline identifica a quienes participarán después. |

| promotion_locality / enrolled_rp | Promoción aleatoria e inscripción voluntaria en el escenario alternativo de IV. |

| poverty_index | Índice utilizado para la regla de elegibilidad del bloque de RD. |

## Trabajo y entrega

La práctica se empieza en clase y se entrega completamente terminada antes de la sesión de resultados. Puede realizarse en pareja; ambos integrantes deben poder explicar las decisiones y resultados. Las respuestas de lectura y los quizzes se realizan individualmente.

En cada bloque entrega el código en R, las tablas o gráficos y respuestas breves. Cuando se pidan controles, usa el conjunto del script del manual: age_hh, age_sp, educ_hh, educ_sp, female_hh, indigenous, hhsize, dirtfloor, bathroom, land y hospital_distance. Reproduce su inferencia: RCT y DiD con agrupación por localidad; IV y RD con errores convencionales en la réplica de referencia. Guarda cada bloque como un análisis separado.

## Bloque 1 Asignación aleatoria

Lectura previa: capítulo 4, pp. 71 a 97, del manual en español de 2017. Recupera el capítulo 3 para discutir los contrafactuales. Correspondencia con el enunciado original: apartados 1, 2 y 3.

En este escenario, las localidades se asignan aleatoriamente al programa. En las localidades asignadas, participan todos los hogares elegibles; en las localidades de comparación no participa ninguno. El resultado es el gasto anual por persona.

1. Antes y después. Selecciona hogares inscritos de localidades con programa: treatment_locality=1 y enrolled=1. Calcula el gasto medio en round=0 y round=1 y la diferencia seguimiento menos baseline. Explica qué otros cambios podrían contribuir a esa diferencia.

2. Inscritos y no inscritos. Selecciona treatment_locality=1 y round=1. Compara el gasto de enrolled=1 y enrolled=0. ¿Qué diferencia en la forma de entrar al programa puede afectar a la interpretación causal?

3. Situación inicial. Selecciona eligible=1 y round=0. Compara el gasto, hhsize y dirtfloor entre localidades asignadas al programa y de comparación. Describe el balance y explica qué permite y qué no permite concluir esta comprobación.

4. Estimación experimental. Selecciona eligible=1 y round=1. Estima la diferencia de gasto entre treatment_locality=1 y treatment_locality=0 mediante medias y regresión simple. Añade después el conjunto de controles del manual. Presenta el efecto, su error estándar agrupado y su intervalo de confianza del 95 %.

5. Interpretación y recomendación. Compara las tres estimaciones. Explica qué contrafactual utiliza cada una y cuál defenderías para interpretar causalmente el resultado bajo el escenario descrito. Identifica la población de referencia y razona qué aporta la estimación al criterio de reducción de 10 dólares, teniendo en cuenta su incertidumbre.

### Resultados para presentar

Una tabla con las tres comparaciones, los dos modelos experimentales y una conclusión breve. Separa el cambio observado, la estimación causal defendida y la recomendación de política.

### Conclusión sobre el programa de salud

Cierra el bloque con una recomendación de 150–200 palabras: efecto e incertidumbre, población, supuesto causal, criterio de 10 dólares y decisión sobre HISP. Utiliza la [guía común de conclusiones](../guia/Conclusiones_sobre_el_programa_HISP.md).

## Bloque 2 Diferencias en diferencias

Lectura previa: capítulo 7, pp. 143 a 158. Correspondencia con el enunciado original: apartado 5.

Utiliza las observaciones de los dos periodos en localidades con programa (treatment_locality=1). Compara hogares inscritos y no inscritos en el escenario principal, identificados mediante enrolled. No apliques el filtro eligible=1, porque eliminaría al grupo de comparación de este ejercicio.

1. Cuatro medias. Construye una tabla con el gasto medio de enrolled=1 y enrolled=0, antes y después del programa. Indica el número de hogares de cada grupo y distingue hogares de observaciones hogar-periodo.

2. Representación gráfica. Dibuja las dos trayectorias entre baseline y seguimiento. Identifica qué puntos observas y qué evolución contrafactual estás suponiendo para los hogares inscritos.

3. Cálculo manual. Calcula el cambio temporal de cada grupo y resta el cambio de los no inscritos al de los inscritos. Interpreta el signo y la magnitud en dólares anuales por persona.

4. Regresión. Estima un modelo con enrolled, round y su interacción. Comprueba qué coeficiente reproduce el cálculo manual. Estima después una variante con el conjunto de controles del manual y comenta los cambios. Presenta intervalos de confianza del 95 % con errores agrupados por localidad.

5. Validez del diseño. Expresa la hipótesis de tendencias paralelas en palabras referidas a HISP. Propón una amenaza concreta. ¿Permiten estos datos examinar las tendencias anteriores al programa? Explica qué información adicional ayudaría a valorar el supuesto y qué límites mantendría esa comprobación.

6. Conclusión. Redacta una recomendación breve que identifique la comparación, la población y el supuesto del que depende tu interpretación. Discute el umbral de 10 dólares sin equiparar significación estadística y relevancia para la decisión.

### Resultados para presentar

Tabla de cuatro medias, gráfico de trayectorias, tabla con los dos modelos y argumento sobre tendencias paralelas. El cálculo manual y la interacción del modelo sin controles deben ser coherentes.

### Conclusión sobre el programa de salud

Cierra el bloque con una recomendación de 150–200 palabras: efecto e incertidumbre, población, supuesto causal, criterio de 10 dólares y decisión sobre HISP. Utiliza la [guía común de conclusiones](../guia/Conclusiones_sobre_el_programa_HISP.md).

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

Cierra el bloque con una recomendación de 150–200 palabras: efecto e incertidumbre, población, supuesto causal, criterio de 10 dólares y decisión sobre HISP. Utiliza la [guía común de conclusiones](../guia/Conclusiones_sobre_el_programa_HISP.md).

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

Cierra el bloque con una recomendación de 150–200 palabras: efecto e incertidumbre, población, supuesto causal, criterio de 10 dólares y decisión sobre HISP. Utiliza la [guía común de conclusiones](../guia/Conclusiones_sobre_el_programa_HISP.md).
