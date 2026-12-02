Feature: Nivel de alineación y detección de brechas requeridas
  Como estudiante universitario
  Quiero visualizar el nivel de alineación de mi perfil técnico frente a una vacante seleccionada
  Para identificar qué porcentaje de las competencias domino y cuáles brechas debo cubrir antes de postular
  User Story: HU-14

  Scenario Outline: Análisis de alineación y resaltado de brechas en SkillTree (AT-14-01 · Normal)
    Given el estudiante tiene registradas las habilidades "<habilidades_registradas>"
    And selecciona una vacante que requiere "<habilidades_vacante>"
    When el estudiante abre el detalle de la oferta
    Then la plataforma calcula el nivel de alineación "<alineacion>"
    And resalta en su SkillTree los nodos de brecha "<nodos_brecha>"

    Examples:
      | habilidades_registradas | habilidades_vacante            | alineacion | nodos_brecha       |
      | Python, SQL            | Python, SQL, Docker, FastAPI  | 50%        | Docker, FastAPI    |
      | Python, SQL, Docker    | Python, SQL, Docker, FastAPI  | 75%        | FastAPI            |

  Scenario: Perfil sin diagnóstico o habilidades registradas (AT-14-02 · Excepcional)
    Given el estudiante aún no completa su diagnóstico ni registra habilidades en su perfil
    When el estudiante selecciona una vacante y abre su detalle
    Then el sistema muestra el aviso de diagnóstico pendiente invitándolo a completar su evaluación inicial para calcular su alineación
