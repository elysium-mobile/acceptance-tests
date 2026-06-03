# Tipo: UI
Feature: Registro en el Boletín de Novedades y Tendencias
  Como visitante profesional, quiero suscribirme al boletín informativo proporcionando mi correo electrónico para recibir actualizaciones sobre el producto y artículos sobre gestión de clima laboral directamente en mi bandeja de entrada.

  Background:
    Given que el visitante se ubica en el formulario de suscripción al newsletter

  Scenario: Suscripción exitosa al boletín con formato de correo correcto
    When ingresa los siguientes datos de contacto en el formulario:
      | campo  | valor                  |
      | correo | rrhh.lider@empresa.com |
    And presiona el botón "Suscribirse"
    Then el sistema muestra en pantalla el mensaje "¡Gracias por suscribirte a nuestro boletín!"
    And el registro de la dirección se almacena con estado "Activo"

  Scenario Outline: Intento de suscripción fallido debido a formato de correo inválido
    When ingresa la dirección de correo electrónico "<correo_invalido>"
    And intenta enviar el formulario presionando el botón "Suscribirse"
    Then el sistema cancela el envío de la solicitud
    And resalta un mensaje de error con el texto "<mensaje_error>"
    Examples:
      | correo_invalido      | mensaje_error                            |
      | rrhh.lider.com       | El correo electrónico no es válido.      |
      | rrhh@empresa         | El formato del correo es incorrecto.     |
      | @dominio.com         | Por favor, complete el campo de correo.  |