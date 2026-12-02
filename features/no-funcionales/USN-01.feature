Feature: Cifrado y seguridad de credenciales
Como administrador del sistema
Quiero que las contraseñas e información sensible se almacenen cifradas mediante algoritmos robustos (BCrypt/AES-256)
Para garantizar la protección de datos personales
User Story: USN-01
Scenario 1: Cifrado de datos en reposo
Given un [nuevo usuario] completa el registro con los siguientes datos:
  | campo      | valor               |
  | correo     | jhosua.test@upc.edu |
  | contraseña | ClaveSegura#2026    |
When el sistema guarda sus [datos] en la base de datos
Then el sistema almacena la [contraseña] como un hash no reversible

Input:
- Nuevo usuario: es la persona que completa el registro en la plataforma
- Datos: son los datos del registro del nuevo usuario, incluida su contraseña
Output:
- Contraseña: es la contraseña del usuario, almacenada en la base de datos como un hash no reversible
