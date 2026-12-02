Feature: Bloqueo de nodos por prerrequisitos técnicos
Como estudiante autodidacta
Quiero visualizar los nodos del SkillTree bloqueados si no he completado los temas previos
Para evitar saltarme bases tecnológicas
User Story: HU-16
Scenario 1: Nodo disponible
Given el [estudiante] completó el [tema previo]
When el [estudiante] consulta el siguiente [nodo] en su SkillTree
Then el sistema muestra el nodo [activo y accesible]

Input:
- Estudiante: es el estudiante que navega por su SkillTree
- Tema previo: es el nodo prerrequisito que el estudiante ya completó
- Nodo: es el siguiente nodo del SkillTree que el estudiante consulta
Output:
- Activo y accesible: es el estado con el que el sistema muestra el nodo consultado, habilitado para el estudiante
Scenario 2: Nodo bloqueado
Given el [estudiante] no ha completado los [prerrequisitos] anteriores según el estado de nodos:
  | nodo           | prerrequisitos_completos | estado_esperado |
  | Consultas SQL  | sí                       | activo          |
  | APIs REST      | no                       | color gris      |
When el [estudiante] hace clic en un [nodo de nivel superior]
Then el sistema mantiene el nodo en [color gris]
And el sistema muestra el [mensaje de bloqueo] "Debes completar los temas anteriores para desbloquear esta habilidad"

Input:
- Estudiante: es el estudiante que navega por su SkillTree
- Prerrequisitos: son los nodos previos que el estudiante aún no ha completado
- Nodo de nivel superior: es el nodo al que el estudiante hace clic y cuyos prerrequisitos están incompletos
Output:
- Color gris: es el color con el que el sistema mantiene el nodo bloqueado
- Mensaje de bloqueo: es el texto que indica al estudiante que debe completar los temas anteriores para desbloquear la habilidad
