Feature: Nivel de alineación y detección de brechas requeridas
  Como estudiante universitario
  Quiero visualizar el nivel de alineación de mi perfil técnico frente a una vacante seleccionada
  Para identificar qué porcentaje de las competencias domino y cuáles brechas debo cubrir antes de postular

  Scenario: Cálculo de alineación y resaltado de brechas en el SkillTree
    Given el estudiante tiene sus habilidades registradas (Python, SQL) y selecciona una vacante que exige Python, SQL, Docker y FastAPI
    When el estudiante abre el detalle de la oferta
    Then la plataforma calcula el nivel de alineación 50% y resalta en su SkillTree los nodos Docker y FastAPI como brechas a cubrir:
      | skill   | estado_perfil | brecha_en_skilltree |
      | Python  | Dominada      | no                  |
      | SQL     | Dominada      | no                  |
      | Docker  | Brecha        | sí                  |
      | FastAPI | Brecha        | sí                  |

  Scenario: Perfil sin diagnóstico o habilidades registradas
    Given el estudiante aún no completa su diagnóstico ni registra habilidades en su perfil
    When selecciona una vacante y abre su detalle
    Then el sistema muestra el aviso de diagnóstico pendiente invitándolo a completar su evaluación inicial para calcular su alineación
