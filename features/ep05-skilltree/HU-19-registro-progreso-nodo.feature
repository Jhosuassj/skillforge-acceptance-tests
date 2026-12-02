Feature: Registro de progreso por nodo completado
  Como estudiante autodidacta
  Quiero marcar manualmente un nodo como "Completado"
  Para llevar un registro actualizado de mi avance

  Scenario Outline: Marcado de nodo (AT-19-01 · Normal)
    Given el estudiante está en el panel de detalle del nodo activo "<nodo>"
    When el estudiante presiona "Marcar como Completado"
    Then la plataforma actualiza el estado del nodo "<nodo>" a "Completado"
    And la plataforma cambia el color del nodo "<nodo>" a verde en la ruta

    # Nodos de ejemplo estimados para la meta Backend Developer
    Examples:
      | nodo                        |
      | Fundamentos de programación |
      | Bases de datos SQL          |
      | APIs REST                   |
      | Autenticación y seguridad   |
