# language: es
Característica: Requisitos no funcionales de seguridad, rendimiento, disponibilidad y precisión NLP
  Como parte de la validación técnica de SkillForge
  Quiero verificar criterios medibles de seguridad, latencia, disponibilidad y precisión del modelo
  Para asegurar la calidad del sistema

  Escenario: Cifrado de contraseñas y datos sensibles en reposo (USN-01)
    Dado que un nuevo usuario envía sus datos de registro:
      | campo      | valor               |
      | correo     | jhosua.test@upc.edu |
      | contraseña | ClaveSegura#2026    |
    Cuando el sistema guarda el registro en la base de datos
    Entonces la contraseña no se almacena en texto plano sino como un hash no reversible

  Esquema del escenario: Tiempo de carga del SkillTree y vacantes menor a 3 segundos (USN-02)
    Dado que un estudiante autenticado navega por la plataforma bajo tráfico normal
    Cuando solicita la carga de la vista "<vista>"
    Entonces el tiempo de respuesta es menor a "<limite_segundos>" segundos

    Ejemplos:
      | vista        | limite_segundos |
      | Mi SkillTree | 3               |
      | Vacantes     | 3               |

  Escenario: Disponibilidad mensual mínima del servicio del 99.5% (USN-03)
    Dado que el sistema opera en producción durante el mes evaluado
    Cuando se consulta el registro de monitoreo de disponibilidad mensual
    Entonces el porcentaje de disponibilidad es mayor o igual a "99.5%"

  Escenario: Precisión mínima del 85% en extracción de skills con NLP (USN-04)
    Dado que el modelo de NLP evalúa un conjunto de prueba de 100 vacantes etiquetadas manualmente
    Cuando se comparan las etiquetas extraídas automáticamente frente al dataset de validación:
      | vacante_id | skills_esperadas     | skills_detectadas_nlp |
      | VAC-001    | Python, SQL, Git     | Python, SQL, Git      |
      | VAC-002    | React, TypeScript    | React, TypeScript     |
      | VAC-003    | Docker, FastAPI, AWS | Docker, FastAPI       |
    Entonces la precisión global del algoritmo es mayor o igual al "85%"