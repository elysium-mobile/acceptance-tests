# Tipo: UI/API
Feature: Acceso Seguro mediante Autenticación de Credenciales
  Como usuario registrado, quiero iniciar sesión de forma segura ingresando mis credenciales validadas, para acceder a mi entorno de trabajo personal y ver mis métricas o participar en los foros de la empresa.

  Background:
    Given que el usuario está en la interfaz de login de la aplicación de SoftWork

  Scenario: Inicio de sesión exitoso con credenciales correctas
    When ingresa las siguientes credenciales en el formulario de acceso:
      | correo_usuario              | contrasenia_acceso |
      | colab1@innovasolutions.com  | SecurePass99!      |
    And hace clic en el botón de ingreso "Iniciar Sesión"
    Then el sistema genera un token JWT válido de sesión segura
    And redirige automáticamente al usuario hacia la pantalla "/dashboard"

  Scenario Outline: Intento de inicio de sesión fallido por datos incorrectos o inválidos
    When ingresa el correo de acceso "<correo_prueba>" y la clave "<clave_prueba>"
    And hace clic en el botón de ingreso "Iniciar Sesión"
    Then la interfaz muestra el siguiente mensaje de error en la pantalla:
      | campo_afectado | mensaje_error                                    |
      | General        | Credenciales no válidas. Intente nuevamente.     |
    And el campo de contraseña permanece vacío por seguridad
    Examples:
      | correo_prueba              | clave_prueba     |
      | colab1@innovasolutions.com | ClaveErronea123  |
      | no_existe@innovasol.com    | SecurePass99!    |