Feature: Registro de progreso por nodo completado
Como estudiante autodidacta
Quiero marcar manualmente un nodo como "Completado"
Para llevar un registro actualizado de mi avance
User Story: HU-19
Scenario 1: Marcado de nodo
Given el [estudiante] está en el panel de detalle de un [nodo activo] con los siguientes datos:
  | nodo                | estado_inicial | estado_final | color_final |
  | SQL y bases de datos | En progreso    | Completado   | verde       |
When el [estudiante] presiona "Marcar como Completado"
Then la plataforma actualiza el [estado del nodo] a "Completado"
And la plataforma cambia el [color del nodo] a verde en la ruta

Input:
- Estudiante: es el estudiante que marca su avance
- Nodo activo: es el nodo habilitado cuyo panel de detalle visualiza el estudiante
Output:
- Estado del nodo: es el estado del nodo en el registro de avance del estudiante, que pasa a "Completado"
- Color del nodo: es el color con el que se muestra el nodo en la ruta, que pasa a verde
