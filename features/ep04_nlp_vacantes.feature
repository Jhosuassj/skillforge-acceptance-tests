# language: es
Característica: Procesamiento de vacantes y alineación con IA/NLP (EP-04)
  Como estudiante universitario
  Quiero que la plataforma traduzca vacantes y extraiga skills mediante NLP
  Para conocer mi compatibilidad cuantitativa y las brechas técnicas requeridas

  Escenario: Traducir al español una oferta laboral en inglés (HU-11)
    Dado que el estudiante visualiza la ficha de una vacante en "inglés"
    Cuando hace clic en "Traducir oferta"
    Entonces el sistema muestra la descripción traducida al "español" manteniendo la estructura original

  Escenario: Extraer etiquetas estandarizadas de skills mediante NLP (HU-12)
    Dado que una oferta laboral contiene el texto de requisitos técnicos:
      """
      Buscamos practicante Backend con experiencia en Python, FastAPI, PostgreSQL y Docker.
      """
    Cuando el algoritmo de NLP procesa la publicación
    Entonces el sistema genera las siguientes etiquetas estandarizadas:
      | skill      | categoria | color   |
      | Python     | Lenguaje  | azul    |
      | FastAPI    | Framework | verde   |
      | PostgreSQL | BaseDatos | morado  |
      | Docker     | DevOps    | naranja |

  Esquema del escenario: Calcular compatibilidad cuantitativa entre perfil y vacante (HU-13)
    Dado que el estudiante tiene dominadas <dominadas> habilidades y la vacante exige <requeridas> habilidades
    Cuando abre la ficha de la oferta
    Entonces el sistema calcula y muestra "<porcentaje>" de compatibilidad

    Ejemplos:
      | dominadas | requeridas | porcentaje |
      | 4         | 5          | 80%        |
      | 3         | 6          | 50%        |
      | 5         | 5          | 100%       |

  Escenario: Resaltar brechas en el SkillTree frente a una vacante seleccionada (HU-14)
    Dado que el estudiante tiene registradas las habilidades "Python" y "Git" en su perfil
    Y selecciona una vacante que requiere las siguientes habilidades:
      | skill      | estado_en_perfil |
      | Python     | Dominada         |
      | Docker     | Brecha           |
      | Kubernetes | Brecha           |
    Cuando abre el detalle de la oferta
    Entonces el sistema calcula la alineación del perfil y resalta en el SkillTree los nodos "Docker" y "Kubernetes"