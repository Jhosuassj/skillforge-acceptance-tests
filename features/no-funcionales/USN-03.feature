Feature: Disponibilidad del servicio
  Como estudiante autodidacta
  Quiero que la plataforma esté disponible el 99.5% del tiempo mensual
  Para acceder a mis recursos de estudio a cualquier hora
  User Story: USN-03

  Scenario Outline: Cumplimiento del umbral mensual de disponibilidad (AT-USN03-01 · Normal)
    Given la plataforma SkillForge opera en producción durante "<periodo>"
    When se consulta el registro de monitoreo de disponibilidad mensual
    Then el sistema evalúa la disponibilidad "<disponibilidad_medida>" frente al mínimo del 99.5% con resultado "<resultado>"

    Examples:
      | periodo       | disponibilidad_medida | resultado   |
      | Mes 1         | 99.8%                 | aprobada    |
      | Mes 2         | 99.5%                 | aprobada    |
      | Mes de prueba | 99.1%                 | no aprobada |

  Scenario: Alerta ante caída o degradación de servicio (AT-USN03-02 · Excepcional)
    Given el sistema de monitoreo detecta una falla crítica o caída de un servicio en producción
    When se supera el umbral de error configurado
    Then el sistema dispara la alerta de monitoreo al equipo técnico para atender el incidente y proteger el SLA mensual
