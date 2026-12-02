Feature: Traducción automática de ofertas laborales
  Como estudiante universitario
  Quiero que la plataforma traduzca al español las ofertas laborales redactadas en otros idiomas
  Para comprender los requisitos sin barreras idiomáticas

  Scenario: Traducción In-App exitosa de oferta en inglés
    Given el estudiante visualiza la ficha de una vacante en idioma extranjero
    And la oferta tiene los siguientes datos de prueba:
      | titulo_vacante                         | idioma_origen | idioma_destino | estructura_mantenida |
      | Junior Backend Engineer - Python & SQL | inglés        | español        | sí                   |
    When el estudiante hace clic en "Traducir oferta"
    Then el sistema despliega la descripción traducida al español manteniendo párrafos, viñetas y estructura original

  Scenario: Oferta ya redactada en español o fallo de servicio de traducción
    Given el estudiante visualiza una vacante que ya está en español o el servicio de traducción presenta una interrupción temporal
    When el estudiante hace clic en "Traducir oferta"
    Then el sistema mantiene el texto original o muestra el mensaje de respaldo indicando que la traducción no está disponible en ese momento
