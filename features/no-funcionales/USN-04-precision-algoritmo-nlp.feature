Feature: Precisión en las recomendaciones del algoritmo NLP
  Como estudiante universitario
  Quiero que el algoritmo de NLP extraiga las etiquetas de skills con al menos 85% de precisión
  Para confiar en el porcentaje de compatibilidad calculado

  Scenario: Validación de precisión mínima del 85% sobre 100 vacantes
    Given el modelo de NLP analiza un conjunto de 100 vacantes de prueba etiquetadas manualmente
    When se comparan las etiquetas extraídas contra la validación manual:
      | vacante_id | skills_esperadas     | skills_detectadas_nlp |
      | VAC-001    | Python, SQL, Git     | Python, SQL, Git      |
      | VAC-002    | React, TypeScript    | React, TypeScript     |
      | VAC-003    | Docker, FastAPI, AWS | Docker, FastAPI       |
    Then la tasa de coincidencia es igual o superior al 85%

  Scenario: Precisión por debajo del umbral en lote de prueba
    Given el modelo de NLP obtiene una tasa de coincidencia inferior al 85% frente a la validación manual
    When se revisa el reporte de métricas de evaluación
    Then el sistema marca la prueba como no conforme para ajustar reglas, sinónimos y tokenización antes de validar nuevamente
