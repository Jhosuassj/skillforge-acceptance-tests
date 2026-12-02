Feature: Tiempo de respuesta de la plataforma
  Como estudiante universitario
  Quiero que la plataforma cargue el SkillTree y las vacantes en menos de 3 segundos
  Para navegar fluidamente sin latencia

  Scenario Outline: Carga rápida bajo tráfico normal (AT-USN02-01 · Normal)
    Given un usuario navega por las pantallas principales
    When el usuario solicita la visualización de "<pantalla>"
    And el sistema renderiza la pantalla en <tiempo_medido> segundos
    Then el sistema evalúa el tiempo de renderizado frente al límite de 3 segundos con resultado "<resultado>"

    # El criterio del informe cubre el SkillTree; las vacantes se incluyen por el texto de la historia
    Examples:
      | pantalla  | tiempo_medido | resultado    |
      | SkillTree | 1.8           | aprobada     |
      | SkillTree | 3.0           | aprobada     |
      | SkillTree | 3.1           | no aprobada  |
      | Vacantes  | 2.6           | aprobada     |
      | Vacantes  | 3.4           | no aprobada  |
