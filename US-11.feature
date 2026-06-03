# Tipo: UI/API
Feature: Finalización de Sesión y Protección de Datos
  Como usuario preocupado por la seguridad, quiero poder cerrar sesión de forma definitiva en el dispositivo actual para asegurar que nadie más pueda ver mi información privada si dejo mi móvil o PC desatendido.

  Background:
    Given que el usuario autenticado tiene una sesión activa en la aplicación móvil

  Scenario: Cierre de sesión voluntario y destrucción del token de acceso
    When selecciona la opción de salida del menú "Cerrar sesión"
    And confirma la acción en la ventana emergente de advertencia
    Then el sistema invalida de forma definitiva el token JWT guardado en el cliente:
      | token_local     | estado_final |
      | localStorage    | Eliminado    |
      | sessionCookie   | Expirado     |
    And la aplicación redirige al usuario a la interfaz raíz de inicio de sesión

  Scenario: Intento ilegal de acceso a rutas privadas después del cierre de sesión
    Given que el usuario cerró la sesión activada previamente
    When intenta acceder de manera directa ingresando las siguientes rutas protegidas:
      | ruta_url              |
      | /dashboard/analytics  |
      | /profile/settings     |
      | /forums/main          |
    Then el sistema deniega el acceso a las vistas privadas por falta de token
    And redirige forzosamente al usuario a la pantalla de login corporativo