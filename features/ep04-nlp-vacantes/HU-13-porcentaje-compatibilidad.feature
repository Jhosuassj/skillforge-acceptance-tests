Feature: Porcentaje de compatibilidad de perfil y vacante
  Como estudiante universitario
  Quiero visualizar un porcentaje numérico de compatibilidad entre mi perfil actual y una vacante seleccionada
  Para evaluar objetivamente mi nivel de preparación

  Scenario Outline: Cálculo cuantitativo explícito de compatibilidad
    Given una oferta laboral exige <total_requeridas> habilidades específicas y el estudiante domina <dominadas> de ellas en su perfil
    When el estudiante abre la ficha de la oferta
    Then el sistema calcula y muestra <porcentaje> de compatibilidad según la fórmula (Habilidades dominadas / Total requeridas) * 100

    Examples:
      | dominadas | total_requeridas | porcentaje |
      | 4         | 5                | 80%        |
      | 3         | 6                | 50%        |
      | 5         | 5                | 100%       |
