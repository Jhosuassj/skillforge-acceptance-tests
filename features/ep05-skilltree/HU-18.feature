Feature: Alerta de tecnologías en obsolescencia
Como estudiante autodidacta
Quiero recibir una alerta en mi SkillTree cuando una tecnología de mi ruta presente una disminución crítica en la demanda del mercado laboral (>60% en 3 meses consecutivos)
Para evaluar si debo reemplazarla por una herramienta emergente
User Story: HU-18
Scenario 1: Alerta de obsolescencia por regla
Given un [nodo] de la ruta contiene una [tecnología] cuya [demanda] cayó más del 60% durante 3 meses seguidos en vacantes activas:
  | periodo | variacion_demanda | supera_60_porciento |
  | Mes 1   | -62%              | sí                  |
  | Mes 2   | -66%              | sí                  |
  | Mes 3   | -70%              | sí                  |
When el [usuario] ingresa a su SkillTree
Then el sistema marca el nodo con una [advertencia roja]
And el sistema sugiere la [tecnología sustituta emergente]

Input:
- Nodo: es el nodo de la ruta del estudiante que contiene la tecnología evaluada
- Tecnología: es la tecnología asociada al nodo
- Demanda: es la variación de la demanda de la tecnología en vacantes activas (caída mayor al 60% durante 3 meses seguidos)
- Usuario: es el estudiante que ingresa a su SkillTree
Output:
- Advertencia roja: es la marca visual que el sistema coloca sobre el nodo en obsolescencia
- Tecnología sustituta emergente: es la herramienta que el sistema sugiere para reemplazar a la tecnología en obsolescencia
