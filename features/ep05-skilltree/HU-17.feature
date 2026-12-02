Feature: Consulta de recursos educativos recomendados
Como estudiante autodidacta
Quiero hacer clic en un nodo específico de mi SkillTree
Para visualizar enlaces a recursos recomendados asociados a esa tecnología
User Story: HU-17
Scenario 1: Despliegue de recursos
Given el [estudiante] interactúa con un [nodo desbloqueado]
When el [estudiante] hace clic sobre el nodo
Then el sistema despliega un [panel lateral] con enlaces directos a [documentación], [videos] y [cursos gratuitos]:
  | tipo_recurso     | recurso_asociado               |
  | Documentación    | Documentación oficial SQL      |
  | Videos           | Curso introductorio en video   |
  | Cursos gratuitos | Curso gratuito para principios |

Input:
- Estudiante: es el estudiante que navega por su SkillTree
- Nodo desbloqueado: es el nodo cuyos prerrequisitos ya fueron completados y sobre el que el estudiante hace clic
Output:
- Panel lateral: es el panel que se despliega junto al SkillTree con los recursos del nodo
- Documentación: son los enlaces a documentación de la tecnología asociada al nodo
- Videos: son los enlaces a videos sobre la tecnología asociada al nodo
- Cursos gratuitos: son los enlaces a cursos sin costo sobre la tecnología asociada al nodo
