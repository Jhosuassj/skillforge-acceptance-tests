Feature: Traducción automática de ofertas laborales
Como estudiante universitario
Quiero que la plataforma traduzca al español las ofertas laborales redactadas en otros idiomas
Para comprender los requisitos sin barreras idiomáticas
User Story: HU-11
Scenario 1: Traducción In-App exitosa de oferta en inglés
Given el [estudiante] visualiza la ficha de una [vacante en idioma extranjero] (por ejemplo, "Junior Backend Engineer - Python & SQL" en inglés)
When el [estudiante] hace clic en "Traducir oferta" con los siguientes datos de prueba:
  | vacante                                | idioma_origen | idioma_destino |
  | Junior Backend Engineer - Python & SQL | inglés        | español        |
  | Backend Developer Intern               | inglés        | español        |
Then el sistema despliega la [descripción traducida] al español manteniendo párrafos, viñetas y estructura original

Input:
- Estudiante: estudiante autenticado que consulta la ficha de la vacante
- Vacante en idioma extranjero: oferta laboral redactada en inglés
Output:
- Descripción traducida: texto en español conservando la estructura original de la vacante
Scenario 2: Oferta ya redactada en español o fallo de servicio de traducción
Given el [estudiante] visualiza una [vacante] que ya está en español o el [servicio de traducción] presenta una interrupción temporal
When el [estudiante] hace clic en "Traducir oferta"
Then el sistema mantiene el texto original o muestra el [mensaje de respaldo] indicando que la traducción no está disponible en ese momento
Input:
- Vacante / servicio de traducción: oferta en español o servicio de traducción no disponible
Output:
- Mensaje de respaldo: aviso claro sin perder la vista de la oferta laboral
