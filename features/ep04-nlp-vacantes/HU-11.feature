Feature: Traducción automática de ofertas laborales
  Como estudiante universitario
  Quiero que la plataforma traduzca al español las ofertas laborales redactadas en otros idiomas
  Para comprender los requisitos sin barreras idiomáticas
  User Story: HU-11

  Scenario Outline: Traducción In-App exitosa (AT-11-01 · Normal)
    Given el estudiante visualiza la ficha de una vacante en el idioma "<idioma_origen>"
    When el estudiante hace clic en "Traducir oferta"
    Then el sistema despliega la descripción traducida al "<idioma_destino>"
    And mantiene párrafos, viñetas y estructura original

    Examples:
      | idioma_origen | idioma_destino |
      | inglés        | español        |
      | portugués     | español        |

  Scenario Outline: Oferta ya en español o fallo de traducción (AT-11-02 · Excepcional)
    Given el estudiante visualiza una vacante con condición "<condicion>"
    When el estudiante hace clic en "Traducir oferta"
    Then el sistema muestra el comportamiento "<resultado>"

    Examples:
      | condicion                         | resultado                                                                 |
      | vacante ya redactada en español   | mantiene el texto original en español                                     |
      | interrupción temporal del servicio| muestra el mensaje indicando que la traducción no está disponible ahora    |
