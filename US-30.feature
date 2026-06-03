# Tipo: UI/API
Feature: Respuesta a Encuesta Diaria de Pulso Emocional
  Como empleado, quiero responder una pregunta de 5 segundos sobre mi estado de ánimo al abrir la app, para que la empresa conozca el pulso diario de satisfacción de forma ágil y sin fricciones.

  Background:
    Given que el empleado abre la aplicación móvil iniciando su jornada laboral

  Scenario: Registro ágil de la encuesta diaria de pulso anímico mediante emojis
    When se presenta de forma emergente la interfaz con la escala de emojis de satisfacción
    And el usuario selecciona la siguiente opción interactiva de respuesta:
      | control_emoji_seleccionado | equivalencia_numerica | descripcion_estado |
      | 😐 (Neutral)               | 3 de 5                | Estado de ánimo normal|
    Then la ventana modal se cierra de forma automática sin provocar fricciones
    And el servidor almacena el registro anónimo para el cálculo del pulso global

  Scenario: Consulta de la vista histórica personal de progreso de bienestar
    When el empleado se dirige a la sección específica "Mi Progreso Emocional"
    Then el componente carga y dibuja una gráfica de líneas con el siguiente histórico:
      | mes_evaluado | total_muestras_respondidas | promedio_felicidad_calculado |
      | Abril 2026   | 22 respuestas              | 4.2 / 5.0                    |
      | Mayo 2026    | 20 respuestas              | 3.8 / 5.0                    |