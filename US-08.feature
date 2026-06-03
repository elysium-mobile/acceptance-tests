# Tipo: UI/API
Feature: Recuperación de Acceso mediante Restablecimiento de Clave
  Como usuario que ha olvidado sus datos de acceso, quiero solicitar el restablecimiento de mi contraseña mediante mi correo electrónico para recuperar la autonomía sobre mi cuenta de manera rápida y segura.

  Background:
    Given que el usuario ha seleccionado la opción de enlace "Olvidé mi contraseña"

  Scenario: Solicitud de restablecimiento exitosa para una cuenta existente
    When especifica su correo electrónico registrado en el campo correspondiente:
      | campo_email | valor_ingresado             |
      | email       | usuario.olvido@innovasol.com|
    And presiona el botón "Enviar enlace de recuperación"
    Then el sistema remite un token temporal con formato de enlace al buzón de destino
    And muestra la pantalla de confirmación con el mensaje "Enlace enviado con éxito"

  Scenario Outline: Solicitud denegada de restablecimiento para correos no registrados
    When ingresa la dirección de correo electrónico "<correo_no_existente>"
    And presiona el botón "Enviar enlace de recuperación"
    Then el sistema no ejecuta ninguna acción de envío de token
    And retorna la alerta de validación en la interfaz móvil:
      | campo | mensaje                                                          |
      | email | El correo ingresado no está asociado a ninguna cuenta activa.   |
    Examples:
      | correo_no_existente     |
      | falso@innovasol.com     |
      | no_registrado@gmail.com |