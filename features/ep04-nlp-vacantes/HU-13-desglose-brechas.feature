Feature: Desglose interactivo de habilidades coincidentes y brechas
  Como estudiante universitario
  Quiero ver el detalle de qué habilidades coinciden con mi perfil y cuáles me faltan al revisar la compatibilidad de una vacante
  Para evaluar objetivamente mi nivel de preparación

  Scenario: Desglose interactivo de habilidades coincidentes y brechas
    Given el sistema muestra el porcentaje de compatibilidad 80% en la oferta
    When el estudiante hace clic sobre la cifra
    Then el sistema despliega las habilidades coincidentes en verde y las habilidades por adquirir en rojo:
      | skill      | estado       | color |
      | Python     | Coincidente  | verde |
      | SQL        | Coincidente  | verde |
      | FastAPI    | Coincidente  | verde |
      | Git        | Coincidente  | verde |
      | Docker     | Por adquirir | rojo  |
