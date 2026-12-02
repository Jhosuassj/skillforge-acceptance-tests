Feature: Extracción de etiquetas de skills con NLP
  Como estudiante universitario
  Quiero que el sistema extraiga las habilidades técnicas de la descripción de la oferta mediante NLP y las presente como etiquetas estandarizadas
  Para identificar rápidamente las tecnologías exigidas sin leer párrafos extensos

  Scenario: Etiquetado automático de habilidades técnicas en texto no estructurado
    Given una oferta laboral contiene el texto "Se requiere experiencia en Python, FastAPI, PostgreSQL y Docker"
    When el algoritmo de NLP procesa la publicación
    Then el sistema genera las etiquetas estandarizadas clasificadas por colores según la tecnología:
      | etiqueta   | categoria_tecnologica | color   |
      | Python     | Lenguaje              | azul    |
      | FastAPI    | Framework             | verde   |
      | PostgreSQL | Base de datos         | morado  |
      | Docker     | Contenedores          | naranja |

  Scenario: Oferta sin habilidades técnicas reconocidas en el catálogo
    Given una oferta laboral describe funciones generales sin mencionar tecnologías del diccionario de skills
    When el algoritmo de NLP analiza el texto
    Then el sistema muestra la etiqueta genérica indicando que no se detectaron skills técnicas específicas
