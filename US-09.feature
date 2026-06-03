# Tipo: UI/API
Feature: Gestión de Perfil y Preferencias de Usuario
  Como empleado, quiero tener la posibilidad de actualizar mi nombre, foto de perfil y cargo dentro de la aplicación para que mi información esté siempre vigente frente a mis compañeros en el muro colaborativo.

  Background:
    Given que el empleado ha iniciado sesión correctamente y se ubica en el menú de "Mi Perfil"

  Scenario: Actualización exitosa de los datos de perfil del empleado
    When ingresa los siguientes cambios en los campos editables del formulario:
      | nombre_editado  | cargo_editado     | foto_url                     |
      | Carlos Alberto  | Líder Técnico QA  | /assets/profiles/carlosA.png |
    And guarda las modificaciones realizadas
    Then el sistema actualiza la información en la base de datos central
    And la interfaz refresca los datos mostrando el cargo "Líder Técnico QA" en tiempo real

  Scenario: Configuración y activación de privacidad desde las opciones de usuario
    When accede a la sección de configuración de opciones de privacidad de la cuenta
    And activa el interruptor de control de identidad con la siguiente regla:
      | interruptor    | estado_seleccionado |
      | Modo Anónimo   | Activo              |
    And hace clic en "Guardar Preferencias"
    Then el sistema almacena el estado de privacidad del perfil como "Protegido"
    And oculta el nombre real y foto en las vistas públicas de los foros de la empresa