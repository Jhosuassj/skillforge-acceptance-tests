Feature: Tiempo de respuesta de la plataforma
Como estudiante universitario
Quiero que la plataforma cargue el SkillTree y las vacantes en menos de 3 segundos
Para navegar fluidamente sin latencia
User Story: USN-02
Scenario 1: Carga rápida bajo tráfico normal
Given un [usuario] navega por las pantallas principales
When el [usuario] solicita la visualización del SkillTree con los siguientes casos:
  | vista_solicitada | tiempo_maximo_seg |
  | SkillTree        | 3                 |
  | Vacantes         | 3                 |
Then el [tiempo de renderizado] no supera los 3 segundos

Input:
- Usuario: es el estudiante que navega por la plataforma y solicita el SkillTree
Output:
- Tiempo de renderizado: es el tiempo, en segundos, que tarda el sistema en mostrar el SkillTree completo
