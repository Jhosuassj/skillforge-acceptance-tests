Feature: Disponibilidad del servicio
Como estudiante autodidacta
Quiero que la plataforma esté disponible el 99.5% del tiempo mensual
Para acceder a mis recursos de estudio a cualquier hora
User Story: USN-03
Scenario 1: Cumplimiento del umbral mensual de disponibilidad en producción
Given la [plataforma SkillForge] opera en [producción] durante un mes calendario con los siguientes registros:
  | periodo     | disponibilidad_registrada | umbral_minimo |
  | Mes actual  | 99.8%                     | 99.5%         |
When se consulta el [registro de monitoreo de disponibilidad mensual]
Then el [porcentaje de disponibilidad] es mayor o igual al 99.5%
Input:
- Plataforma SkillForge y producción: entorno productivo monitoreado durante el mes
Output:
- Registro de disponibilidad mensual y porcentaje de disponibilidad: métrica de uptime igual o superior al 99.5%
Scenario 2: Alerta ante caída o degradación de servicio
Given el [sistema de monitoreo] detecta una falla crítica o caída de un servicio en [producción]
When se supera el umbral de error configurado
Then el sistema dispara la [alerta de monitoreo] al equipo técnico para atender el incidente y proteger el SLA mensual
Input:
- Sistema de monitoreo y producción: evento de falla o caída detectado en el servidor
Output:
- Alerta de monitoreo: notificación de incidente para respuesta rápida
