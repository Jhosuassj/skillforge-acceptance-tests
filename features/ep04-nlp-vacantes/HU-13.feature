Feature: Porcentaje de compatibilidad de perfil y vacante
Como estudiante universitario
Quiero visualizar un porcentaje numérico de compatibilidad entre mi perfil actual y una vacante seleccionada
Para evaluar objetivamente mi nivel de preparación
User Story: HU-13
Scenario 1: Cálculo cuantitativo explícito de compatibilidad
Given una [oferta laboral] exige 5 habilidades específicas y el [estudiante] domina 4 de ellas en su perfil con los siguientes casos:
  | habilidades_dominadas | total_requeridas | compatibilidad_esperada |
  | 4                     | 5                | 80%                     |
  | 3                     | 6                | 50%                     |
When el [estudiante] abre la ficha de la oferta
Then el sistema calcula y muestra 80% de compatibilidad según la fórmula (Habilidades dominadas / Total requeridas) * 100

Input:
- Oferta laboral: vacante con 5 skills requeridas
- Habilidades en su perfil: 4 skills dominadas por el estudiante
Output:
- Porcentaje de compatibilidad: 80% calculado con (4 / 5) * 100
Scenario 2: Desglose interactivo de habilidades coincidentes y brechas
Given el sistema muestra el [porcentaje de compatibilidad] (por ejemplo, 80%) en la oferta
When el [estudiante] hace clic sobre la cifra
Then el sistema despliega las [habilidades coincidentes] en verde y las [habilidades por adquirir] en rojo:
  | habilidad | estado       | color |
  | Python    | Coincidente  | verde |
  | SQL       | Coincidente  | verde |
  | Docker    | Por adquirir | rojo  |

Input:
- Porcentaje de compatibilidad: indicador numérico visible en la tarjeta o ficha de la vacante
Output:
- Habilidades coincidentes (verde) y habilidades por adquirir (rojo): detalle visual de brechas frente al puesto
