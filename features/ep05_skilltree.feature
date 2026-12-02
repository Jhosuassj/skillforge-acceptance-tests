# language: es
Característica: Generación y navegación del SkillTree (EP-05)
  Como estudiante autodidacta
  Quiero explorar una ruta de aprendizaje interactiva por jerarquía y alertas de obsolescencia
  Para estudiar de manera estructurada

  Escenario: Generar automáticamente el SkillTree a partir de brechas técnicas (HU-15)
    Dado que el estudiante completó su diagnóstico técnico con las siguientes brechas:
      | tecnologia | nivel_actual | prioridad |
      | SQL        | Básico       | Alta      |
      | APIs REST  | Inicial      | Media     |
    Cuando presiona "Generar mi Ruta"
    Entonces el sistema crea y despliega el árbol de habilidades interactivo en la pantalla principal

  Escenario: Intentar acceder al SkillTree sin haber completado el diagnóstico (HU-15)
    Dado que el estudiante no ha realizado el autodiagnóstico
    Cuando intenta acceder a "Mi SkillTree"
    Entonces el sistema muestra el mensaje "Debes completar tu diagnóstico para generar tu ruta de aprendizaje"

  Esquema del escenario: Validar acceso a nodos según prerrequisitos técnicos (HU-16)
    Dado que el estudiante completó los temas previos "<prerrequisitos_completados>"
    Cuando consulta o hace clic en el nodo "<nodo_objetivo>" del SkillTree
    Entonces el sistema muestra el estado "<estado_visual>" y el resultado "<resultado_esperado>"

    Ejemplos:
      | prerrequisitos_completados | nodo_objetivo | estado_visual | resultado_esperado                                                           |
      | Fundamentos de SQL           | Consultas SQL | activo        | Nodo accesible para iniciar estudio                                          |
      | Ninguno                      | APIs REST     | gris          | Muestra "Debes completar los temas anteriores para desbloquear esta habilidad" |

  Escenario: Consultar recursos recomendados de un nodo desbloqueado (HU-17)
    Dado que el estudiante interactúa con el nodo desbloqueado "SQL y bases de datos"
    Cuando hace clic sobre el nodo
    Entonces el sistema despliega un panel lateral con los siguientes recursos:
      | tipo_recurso      | titulo_recurso                 |
      | Documentación     | Documentación oficial SQL      |
      | Videos            | Curso introductorio en video   |
      | Cursos gratuitos  | Curso gratuito para principios |

  Escenario: Alertar tecnología con caída crítica de demanda mayor al 60% en 3 meses (HU-18)
    Dado que el nodo "jQuery" registra la siguiente variación de demanda en vacantes activas:
      | mes   | variacion_demanda |
      | Mes 1 | -62%              |
      | Mes 2 | -65%              |
      | Mes 3 | -68%              |
    Cuando el estudiante ingresa a su SkillTree
    Entonces el sistema marca el nodo "jQuery" con una advertencia roja y sugiere una tecnología sustituta emergente

  Escenario: Marcar un nodo activo como completado (HU-19)
    Dado que el estudiante está en el panel de detalle del nodo activo "SQL y bases de datos"
    Cuando presiona "Marcar como Completado"
    Entonces el sistema actualiza el estado del nodo a "Completado" y cambia su color a "verde" en la ruta