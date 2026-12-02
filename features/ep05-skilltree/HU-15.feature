Feature: Generación automática del SkillTree personalizado
Como estudiante autodidacta
Quiero que el sistema genere automáticamente un "SkillTree" basado en mis brechas técnicas
Para tener una ruta de aprendizaje personalizada
User Story: HU-15
Scenario 1: Generación de ruta
Given el [estudiante] completó su [diagnóstico técnico] con las siguientes brechas:
  | brecha_tecnica | nivel_actual | prioridad |
  | SQL            | Básico       | Alta      |
  | APIs REST      | Inicial      | Media     |
When el [estudiante] presiona "Generar mi Ruta"
Then el sistema crea y despliega el [árbol de habilidades] interactivo en la pantalla principal

Input:
- Estudiante: es el estudiante autenticado en la plataforma que realiza la acción
- Diagnóstico técnico: es el resultado del cuestionario técnico inicial, con las brechas técnicas del estudiante
Output:
- Árbol de habilidades: es el SkillTree interactivo que se muestra en la pantalla principal, generado según las brechas técnicas del estudiante
Scenario 2: Intento sin diagnóstico
Given el [estudiante] no ha realizado el [autodiagnóstico]
When el [estudiante] intenta acceder a "Mi SkillTree"
Then el sistema muestra el [mensaje de diagnóstico pendiente] "Debes completar tu diagnóstico para generar tu ruta de aprendizaje"

Input:
- Estudiante: es el estudiante que intenta acceder a su SkillTree
- Autodiagnóstico: es el cuestionario técnico inicial que el estudiante aún no ha completado
Output:
- Mensaje de diagnóstico pendiente: es el texto que indica al estudiante que debe completar su diagnóstico para generar su ruta de aprendizaje
