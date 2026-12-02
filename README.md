# SkillForge – Acceptance Tests

Pruebas de aceptación de SkillForge – Nexus Skills, escritas en Gherkin.
Curso 1ASI0786 Ingeniería de Requisitos – Capítulo IV: Validation.

## Estructura
features/
ep04-nlp-vacantes/  HU-11 a HU-14 (EP-04: Procesamiento de Vacantes y Alineación con IA/NLP)
ep05-skilltree/     HU-15 a HU-19 (EP-05: Generación y Navegación del SkillTree)
no-funcionales/     USN-01 a USN-04 (Requisitos No Funcionales)

## Tests y User Stories relacionadas

| ID test | Historia | Tipo | Escenario |
| --- | --- | --- | --- |
| AT-11-01 | HU-11 | Normal | Traducción In-App exitosa de oferta en idioma extranjero |
| AT-11-02 | HU-11 | Excepcional | Oferta ya redactada en español o fallo de servicio de traducción |
| AT-12-01 | HU-12 | Normal | Etiquetado automático de habilidades técnicas en texto no estructurado |
| AT-12-02 | HU-12 | Excepcional | Oferta sin habilidades técnicas reconocidas en el catálogo |
| AT-13-01 | HU-13 | Normal | Cálculo cuantitativo explícito de compatibilidad |
| AT-13-02 | HU-13 | Alternativo | Desglose interactivo de habilidades coincidentes y brechas |
| AT-14-01 | HU-14 | Normal | Cálculo de alineación y resaltado de brechas en el SkillTree |
| AT-14-02 | HU-14 | Excepcional | Perfil sin diagnóstico o habilidades registradas |
| AT-15-01 | HU-15 | Normal | Generación de ruta |
| AT-15-02 | HU-15 | Excepcional | Intento sin diagnóstico |
| AT-15-03 | HU-15 | Alternativo | El árbol refleja la cantidad de brechas |
| AT-16-01 | HU-16 | Normal | Nodo disponible |
| AT-16-02 | HU-16 | Excepcional | Nodo bloqueado |
| AT-16-03 | HU-16 | Alternativo | Nodo con varios prerrequisitos |
| AT-17-01 | HU-17 | Normal | Despliegue de recursos |
| AT-17-02 | HU-17 | Excepcional | Un nodo bloqueado no despliega recursos |
| AT-17-03 | HU-17 | Alternativo | Recursos en cada nodo desbloqueado |
| AT-18-01 | HU-18 | Normal | Alerta de obsolescencia por regla |
| AT-18-02 | HU-18 | Alternativo (valores límite) | Valores límite de la regla de demanda |
| AT-19-01 | HU-19 | Normal | Marcado de nodo |
| AT-19-02 | HU-19 | Alternativo | Completar un nodo habilita el siguiente |
| AT-19-03 | HU-19 | Alternativo | Completar nodos en secuencia |
| AT-USN01-01 | USN-01 | Normal | Cifrado de datos en reposo |
| AT-USN01-02 | USN-01 | Alternativo | La información sensible no se almacena en texto plano |
| AT-USN02-01 | USN-02 | Normal | Carga rápida bajo tráfico normal |
| AT-USN02-02 | USN-02 | Alternativo (valores límite) | Valores límite del tiempo de renderizado |
| AT-USN03-01 | USN-03 | Normal | Cumplimiento del umbral mensual de disponibilidad en producción |
| AT-USN03-02 | USN-03 | Excepcional | Alerta ante caída o degradación de servicio |
| AT-USN04-01 | USN-04 | Normal | Validación de precisión mínima del 85% sobre 100 vacantes |
| AT-USN04-02 | USN-04 | Excepcional | Precisión por debajo del umbral en lote de prueba |
