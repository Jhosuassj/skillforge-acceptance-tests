Feature: Porcentaje de compatibilidad de perfil y vacante
  Como estudiante universitario
  Quiero visualizar un porcentaje numérico de compatibilidad entre mi perfil actual y una vacante seleccionada
  Para evaluar objetivamente mi nivel de preparación
  User Story: HU-13

  Scenario Outline: Cálculo cuantitativo explícito de compatibilidad (AT-13-01 · Normal)
    Given una oferta laboral exige <total_requeridas> habilidades específicas
    And el estudiante domina <habilidades_dominadas> habilidades en su perfil
    When el estudiante abre la ficha de la oferta
    Then el sistema calcula y muestra "<porcentaje>" de compatibilidad según "(Habilidades dominadas / Total requeridas) * 100"

    Examples:
      | total_requeridas | habilidades_dominadas | porcentaje |
      | 5                | 4                     | 80%        |
      | 6                | 3                     | 50%        |
      | 5                | 5                     | 100%       |

  Scenario Outline: Desglose interactivo de habilidades coincidentes y brechas (AT-13-02 · Normal)
    Given el sistema muestra el porcentaje de compatibilidad en la oferta
    When el estudiante hace clic sobre la cifra
    Then el sistema muestra la habilidad "<skill>" con estado "<estado>" y color "<color>"

    Examples:
      | skill      | estado       | color |
      | Python     | Coincidente  | verde |
      | SQL        | Coincidente  | verde |
      | Docker     | Por adquirir | rojo  |
      | Kubernetes | Por adquirir | rojo  |
