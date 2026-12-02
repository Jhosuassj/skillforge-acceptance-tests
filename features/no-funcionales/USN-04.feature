Feature: Precisión en las recomendaciones del algoritmo NLP
  Como estudiante universitario
  Quiero que el algoritmo de NLP extraiga las etiquetas de skills con al menos 85% de precisión
  Para confiar en el porcentaje de compatibilidad calculado
  User Story: USN-04

  Scenario Outline: Validación de precisión mínima del 85% sobre 100 vacantes (AT-USN04-01 · Normal)
    Given el modelo de NLP analiza <cantidad_vacantes> vacantes de prueba etiquetadas manualmente
    When se comparan las etiquetas extraídas contra la validación manual
    Then el sistema obtiene una tasa de coincidencia de "<tasa_coincidencia>" con resultado "<resultado>"

    Examples:
      | cantidad_vacantes | tasa_coincidencia | resultado   |
      | 100               | 88%               | aprobada    |
      | 100               | 85%               | aprobada    |
      | 100               | 81%               | no aprobada |

  Scenario: Precisión por debajo del umbral en lote de prueba (AT-USN04-02 · Excepcional)
    Given el modelo de NLP obtiene una tasa de coincidencia inferior al 85% frente a la validación manual
    When se revisa el reporte de métricas de evaluación
    Then el sistema marca la prueba como no conforme para ajustar reglas, sinónimos y tokenización antes de validar nuevamente
