Feature: Precisión en las recomendaciones del algoritmo NLP
Como estudiante universitario
Quiero que el algoritmo de NLP extraiga las etiquetas de skills con al menos 85% de precisión
Para confiar en el porcentaje de compatibilidad calculado
User Story: USN-04
Scenario 1: Validación de precisión mínima del 85% sobre 100 vacantes
Given el [modelo de NLP] analiza un conjunto de [100 vacantes de prueba] etiquetadas manualmente
When se comparan las [etiquetas extraídas] contra la [validación manual]:
  | vacante_id | skills_esperadas     | skills_detectadas_nlp |
  | VAC-001    | Python, SQL, Git     | Python, SQL, Git      |
  | VAC-002    | React, TypeScript    | React, TypeScript     |
  | VAC-003    | Docker, FastAPI, AWS | Docker, FastAPI       |
Then la [tasa de coincidencia] es igual o superior al 85%
Input:
- Modelo de NLP y 100 vacantes de prueba: conjunto de ofertas laborales de referencia
Output:
- Etiquetas extraídas, validación manual y tasa de coincidencia: porcentaje de acierto >= 85%
Scenario 2: Precisión por debajo del umbral en lote de prueba
Given el [modelo de NLP] obtiene una [tasa de coincidencia] inferior al 85% frente a la [validación manual]
When se revisa el [reporte de métricas de evaluación]
Then el sistema marca la prueba como no conforme para ajustar reglas, sinónimos y tokenización antes de validar nuevamente
Input:
- Tasa de coincidencia (< 85%) y validación manual: resultado de evaluación del lote de vacantes
Output:
- Reporte de métricas de evaluación: diagnóstico de precisión por debajo del umbral requerido
