Feature: Generación automática del SkillTree personalizado
  Como estudiante autodidacta
  Quiero que el sistema genere automáticamente un "SkillTree" basado en mis brechas técnicas
  Para tener una ruta de aprendizaje personalizada

  Scenario Outline: Generación de ruta (AT-15-01 · Normal)
    Given el estudiante completó su diagnóstico técnico con las brechas "<brechas>"
    When el estudiante presiona "Generar mi Ruta"
    Then el sistema crea y despliega el árbol de habilidades interactivo en la pantalla principal
    And el árbol de habilidades contiene <cantidad_nodos> nodos, uno por cada brecha

    # Brechas de ejemplo para la meta Backend Developer
    Examples:
      | brechas                                                                      | cantidad_nodos |
      | Bases de datos SQL                                                           | 1              |
      | Bases de datos SQL, APIs REST                                                | 2              |
      | Fundamentos de programación, Bases de datos SQL, APIs REST                   | 3              |
      | Fundamentos de programación, Bases de datos SQL, APIs REST, Autenticación y seguridad | 4         |

  Scenario Outline: Intento sin diagnóstico (AT-15-02 · Excepcional)
    Given el estudiante no ha realizado el autodiagnóstico
    And el estudiante <situacion>
    When el estudiante intenta acceder a "Mi SkillTree"
    Then el sistema muestra el mensaje "Debes completar tu diagnóstico para generar tu ruta de aprendizaje"

    Examples:
      | situacion                               |
      | nunca ingresó al cuestionario técnico     |
      | abandonó el cuestionario técnico sin enviarlo |
