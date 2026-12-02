Feature: Extracción de etiquetas de skills con NLP
Como estudiante universitario
Quiero que el sistema extraiga las habilidades técnicas de la descripción de la oferta mediante NLP y las presente como etiquetas estandarizadas
Para identificar rápidamente las tecnologías exigidas sin leer párrafos extensos
User Story: HU-12
Scenario 1: Etiquetado automático de habilidades técnicas en texto no estructurado
Given una [oferta laboral] contiene el texto "Se requiere experiencia en Python, FastAPI, PostgreSQL y Docker"
When el [algoritmo de NLP] procesa la publicación
Then el sistema genera las [etiquetas estandarizadas] (Python, FastAPI, PostgreSQL, Docker) clasificadas por colores según la tecnología:
  | etiqueta   | categoria_tecnologica | color   |
  | Python     | Lenguaje              | azul    |
  | FastAPI    | Framework             | verde   |
  | PostgreSQL | Base de datos         | morado  |
  | Docker     | Contenedores          | naranja |

Input:
- Oferta laboral: descripción de vacante con requisitos técnicos en texto libre
- Algoritmo de NLP: módulo de extracción de entidades y habilidades técnicas
Output:
- Etiquetas estandarizadas: chips o etiquetas agrupadas y coloreadas por categoría tecnológica
Scenario 2: Oferta sin habilidades técnicas reconocidas en el catálogo
Given una [oferta laboral] describe funciones generales sin mencionar tecnologías del diccionario de skills
When el [algoritmo de NLP] analiza el texto
Then el sistema muestra la [etiqueta genérica] indicando que no se detectaron skills técnicas específicas
Input:
- Oferta laboral: publicación sin términos técnicos mapeados
Output:
- Etiqueta genérica: indicador visual de respaldo cuando no hay coincidencias
