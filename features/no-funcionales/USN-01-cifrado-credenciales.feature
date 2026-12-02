Feature: Cifrado y seguridad de credenciales
  Como administrador del sistema
  Quiero que las contraseñas e información sensible se almacenen cifradas mediante algoritmos robustos (BCrypt/AES-256)
  Para garantizar la protección de datos personales

  Scenario Outline: Cifrado de datos en reposo (AT-USN01-01 · Normal)
    Given un nuevo usuario completa el registro con el correo "<correo>" y la contraseña "<contraseña>"
    When el sistema guarda sus datos en la base de datos
    Then el sistema almacena la contraseña como un hash no reversible
    And el sistema almacena un valor distinto de "<contraseña>"

    Examples:
      | correo                | contraseña                           |
      | usuario1@correo.com   | abc12345                             |
      | usuario2@correo.com   | Skill#Forge2026                      |
      | usuario3@correo.com   | Contraseña_Larga_Con_Símbolos!2026 |
