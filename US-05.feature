# Tipo: UI
Feature: Solicitud Formal de Demostración Personalizada
  Como líder de gestión de talento, quiero completar un formulario de contacto para solicitar una demostración en vivo con un asesor comercial, de modo que pueda resolver dudas específicas sobre la implementación técnica.

  Background:
    Given que el líder de talento se encuentra en la sección del formulario de demostración comercial

  Scenario: Envío exitoso de solicitud de demostración con datos válidos
    When completa todos los campos del formulario con los siguientes valores:
      | campo         | valor                   |
      | nombre        | Carlos Mendoza          |
      | correo        | c.mendoza@corporacion.pe|
      | empresa       | Corporación Mendoza     |
      | tamano_equipo | 150 empleados           |
    And hace clic en el botón de confirmación "Enviar Solicitud"
    Then el sistema registra la información en el módulo CRM comercial
    And muestra en pantalla el mensaje de confirmación "Solicitud recibida correctamente"

  Scenario: Intento de envío de formulario omitiendo campos obligatorios
    When intenta enviar el formulario dejando campos vacíos:
      | nombre | correo            | empresa | tamano_equipo |
      |        | mendoza@correo.pe |         | 150 empleados |
    And presiona el botón "Enviar Solicitud"
    Then el sistema bloquea el procesamiento del formulario corporativo
    And marca con color rojo los siguientes campos requeridos:
      | campo_bloqueado | motivo                 |
      | nombre          | Campo obligatorio      |
      | empresa         | Campo obligatorio      |