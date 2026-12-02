Feature: Disponibilidad del servicio
  Como estudiante autodidacta
  Quiero que la plataforma esté disponible el 99.5% del tiempo mensual
  Para acceder a mis recursos de estudio a cualquier hora

  Scenario: Cumplimiento del umbral mensual de disponibilidad en producción
    Given la plataforma SkillForge opera en producción durante un mes calendario
    When se consulta el registro de monitoreo de disponibilidad mensual
    Then el porcentaje de disponibilidad es mayor o igual al 99.5%

  Scenario: Alerta ante caída o degradación de servicio
    Given el sistema de monitoreo detecta una falla crítica o caída de un servicio en producción
    When se supera el umbral de error configurado
    Then el sistema dispara la alerta de monitoreo al equipo técnico para atender el incidente y proteger el SLA mensual
