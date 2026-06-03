# Tipo: UI/API
Feature: Registro de Usuario mediante Dominio Corporativo
  Como empleado de una empresa cliente, quiero registrar mi cuenta utilizando exclusivamente mi correo institucional para que el sistema valide automáticamente que pertenezco a una organización con licencia activa.

  Background:
    Given que el empleado abre la pantalla de registro de la aplicación móvil de SoftWork

  Scenario: Validación exitosa y envío de código de verificación por dominio corporativo válido
    When ingresa los siguientes datos para la creación de su cuenta:
      | nombre          | correo_institucional      | contraseña   |
      | Juan Pérez      | jperez@innovasolutions.com | Pass123_corp |
    And presiona el botón "Crear Cuenta"
    Then la API de autenticación acepta la solicitud de registro corporativo
    And el sistema envía un código OTP al correo "jperez@innovasolutions.com"
    And se visualiza la interfaz de entrada para el código de verificación

  Scenario Outline: Rechazo de registro utilizando correos electrónicos de dominio genérico
    When intenta registrarse en el sistema con el correo electrónico "<correo_genérico>"
    And presiona el botón "Crear Cuenta"
    Then el sistema detiene el proceso de creación de la cuenta de usuario
    And se despliega la siguiente alerta de error en la pantalla de la app:
      | tipo_alerta | mensaje_esperado                                            |
      | Validación  | Registro denegado: solo se aceptan correos corporativos.    |
    Examples:
      | correo_genérico     |
      | jperez@gmail.com    |
      | rrhh_user@outlook.com|
      | empleado@yahoo.es   |