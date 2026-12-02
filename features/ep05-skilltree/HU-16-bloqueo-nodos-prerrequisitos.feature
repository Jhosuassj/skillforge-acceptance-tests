Feature: Bloqueo de nodos por prerrequisitos técnicos
  Como estudiante autodidacta
  Quiero visualizar los nodos del SkillTree bloqueados si no he completado los temas previos
  Para evitar saltarme bases tecnológicas

  Background:
    # Nodos de ejemplo estimados para la meta Backend Developer
    Given el estudiante tiene un SkillTree con los siguientes nodos:
      | nodo                        | prerrequisito                              |
      | Fundamentos de programación | ninguno                                    |
      | Bases de datos SQL          | Fundamentos de programación                |
      | APIs REST                   | Fundamentos de programación, Bases de datos SQL |
      | Autenticación y seguridad   | APIs REST                                  |

  Scenario Outline: Nodo disponible (AT-16-01 · Normal)
    Given el estudiante completó los temas previos "<temas_previos>"
    When el estudiante consulta el siguiente nodo "<nodo>" en su SkillTree
    Then el sistema muestra el nodo "<nodo>" activo y accesible

    Examples:
      | temas_previos                               | nodo                      |
      | Fundamentos de programación                 | Bases de datos SQL        |
      | Fundamentos de programación, Bases de datos SQL | APIs REST               |
      | APIs REST                                   | Autenticación y seguridad |

  Scenario Outline: Nodo bloqueado (AT-16-02 · Excepcional)
    Given el estudiante no ha completado los prerrequisitos anteriores "<prerrequisitos_pendientes>"
    When el estudiante hace clic en el nodo de nivel superior "<nodo>"
    Then el sistema mantiene el nodo "<nodo>" en gris
    And el sistema muestra el mensaje "Debes completar los temas anteriores para desbloquear esta habilidad"

    Examples:
      | prerrequisitos_pendientes                   | nodo                      |
      | Fundamentos de programación                 | Bases de datos SQL        |
      | Bases de datos SQL                          | APIs REST                 |
      | Fundamentos de programación, Bases de datos SQL | APIs REST               |
      | APIs REST                                   | Autenticación y seguridad |
