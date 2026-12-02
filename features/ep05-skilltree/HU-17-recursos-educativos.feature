Feature: Consulta de recursos educativos recomendados
  Como estudiante autodidacta
  Quiero hacer clic en un nodo específico de mi SkillTree
  Para visualizar enlaces a recursos recomendados asociados a esa tecnología

  Scenario Outline: Despliegue de recursos (AT-17-01 · Normal)
    Given el estudiante interactúa con el nodo desbloqueado "<nodo>"
    When el estudiante hace clic sobre el nodo "<nodo>"
    Then el sistema despliega un panel lateral con enlaces directos a:
      | tipo_recurso     |
      | Documentación    |
      | Videos           |
      | Cursos gratuitos |

    # Nodos de ejemplo estimados para la meta Backend Developer
    Examples:
      | nodo                        |
      | Fundamentos de programación |
      | Bases de datos SQL          |
      | APIs REST                   |
