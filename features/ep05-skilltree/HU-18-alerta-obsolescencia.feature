Feature: Alerta de tecnologías en obsolescencia
  Como estudiante autodidacta
  Quiero recibir una alerta en mi SkillTree cuando una tecnología de mi ruta presente una disminución crítica en la demanda del mercado laboral (>60% en 3 meses consecutivos)
  Para evaluar si debo reemplazarla por una herramienta emergente

  Scenario Outline: Alerta de obsolescencia por regla (AT-18-01 · Normal)
    Given un nodo de la ruta contiene una tecnología cuya demanda cayó <caida>% durante <meses> meses seguidos en vacantes activas
    When el usuario ingresa a su SkillTree
    Then el sistema <advertencia> en ese nodo
    And el sistema <sugerencia> la tecnología sustituta emergente

    # Regla del criterio: más del 60% durante 3 meses consecutivos
    Examples:
      | caida | meses | advertencia               | sugerencia |
      | 61    | 3     | marca una advertencia roja    | sugiere    |
      | 85    | 3     | marca una advertencia roja    | sugiere    |
      | 60    | 3     | no marca advertencia roja | no sugiere |
      | 61    | 2     | no marca advertencia roja | no sugiere |
      | 59    | 3     | no marca advertencia roja | no sugiere |
      | 0     | 3     | no marca advertencia roja | no sugiere |
