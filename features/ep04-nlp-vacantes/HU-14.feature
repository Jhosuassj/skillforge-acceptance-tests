Feature: Nivel de alineación y detección de brechas requeridas
Como estudiante universitario
Quiero visualizar el nivel de alineación de mi perfil técnico frente a una vacante seleccionada
Para identificar qué porcentaje de las competencias domino y cuáles brechas debo cubrir antes de postular
User Story: HU-14
Scenario 1: Cálculo de alineación y resaltado de brechas en el SkillTree
Given el [estudiante] tiene sus [habilidades registradas] (Python, SQL) y selecciona una [vacante] que exige Python, SQL, Docker y FastAPI:
  | competencia | estado_perfil | brecha_en_skilltree |
  | Python      | Dominada      | no                  |
  | SQL         | Dominada      | no                  |
  | Docker      | Brecha        | sí                  |
  | FastAPI     | Brecha        | sí                  |
When el [estudiante] abre el detalle de la oferta
Then la plataforma calcula el [nivel de alineación] (50%) y resalta en su [SkillTree] los nodos Docker y FastAPI como brechas a cubrir

Input:
- Habilidades registradas: competencias del perfil del estudiante
- Vacante: oferta laboral con lista de skills requeridas
Output:
- Nivel de alineación y SkillTree: porcentaje de alineación y nodos resaltados correspondientes a las brechas
Scenario 2: Perfil sin diagnóstico o habilidades registradas
Given el [estudiante] aún no completa su diagnóstico ni registra habilidades en su perfil
When selecciona una [vacante] y abre su detalle
Then el sistema muestra el [aviso de diagnóstico pendiente] invitándolo a completar su evaluación inicial para calcular su alineación
Input:
- Vacante: oferta laboral seleccionada por el usuario
Output:
- Aviso de diagnóstico pendiente: mensaje orientativo en lugar del porcentaje de alineación
