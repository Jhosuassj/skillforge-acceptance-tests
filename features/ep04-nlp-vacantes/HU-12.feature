Feature: Extracción de etiquetas de skills con NLP
  Como estudiante universitario
  Quiero que el sistema extraiga las habilidades técnicas de la descripción de la oferta mediante NLP y las presente como etiquetas estandarizadas
  Para identificar rápidamente las tecnologías exigidas sin leer párrafos extensos
  User Story: HU-12

  Scenario Outline: Etiquetado automático de habilidades técnicas (AT-12-01 · Normal)
    Given una oferta laboral contiene el requisito técnico "<texto_requisito>"
    When el algoritmo de NLP procesa la publicación
    Then el sistema genera la etiqueta estandarizada "<etiqueta>" clasificada en la categoría "<categoria>"

    # Ejemplos de etiquetas estandarizadas por categoría tecnológica
    Examples:
      | texto_requisito | etiqueta   | categoria     |
      | Python          | Python     | Lenguaje      |
      | FastAPI         | FastAPI    | Framework     |
      | PostgreSQL      | PostgreSQL | Base de datos |
      | Docker          | Docker     | Contenedores  |

  Scenario: Oferta sin habilidades técnicas reconocidas (AT-12-02 · Excepcional)
    Given una oferta laboral describe funciones generales sin mencionar tecnologías del diccionario de skills
    When el algoritmo de NLP analiza el texto
    Then el sistema muestra la etiqueta genérica indicando que no se detectaron skills técnicas específicas
