# Práctica de la sesión 05: Diferencias en diferencias: resultados

Marco del caso, datos y entrega: [actividad HISP completa](https://github.com/JavierBas/MEDEPP-Metodos-Econometricos/blob/main/practicas/Actividad_HISP.md).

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

Cierra el bloque con una recomendación de 150–200 palabras: efecto e incertidumbre, población, supuesto causal, criterio de 10 dólares y decisión sobre HISP. Utiliza la [guía común de conclusiones](Guia_conclusiones_HISP.md).
