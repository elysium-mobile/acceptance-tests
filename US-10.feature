# Tipo: UI/API
Feature: Activación de Identidad Protegida (Modo Anónimo)
  Como colaborador que desea emitir opiniones honestas, quiero activar el modo anónimo en mi configuración para que mi nombre y foto no sean visibles al publicar en foros sensibles o responder encuestas críticas.

  Background:
    Given que el colaborador está redactando un nuevo post en la sección de foros de discusión

  Scenario: Publicación en el foro con la identidad protegida activa
    When habilita el interruptor de privacidad dentro de la vista de creación:
      | control             | estado |
      | Publicar de forma anónima | ON     |
    And presiona el botón de envío "Publicar Contenido"
    Then el servidor oculta los metadatos de autoría en el payload público
    And el mensaje se visualiza en el muro mostrando el nombre de autor "Usuario Anónimo"

  Scenario: Publicación en el foro desactivando el modo de identidad protegida
    When cambia el interruptor de privacidad a la siguiente posición:
      | control             | estado |
      | Publicar de forma anónima | OFF    |
    And envía la publicación al muro de discusión del equipo
    Then el sistema recupera los datos guardados en la cuenta del usuario:
      | parametro_autor | visibilidad |
      | Nombre Real     | Visible     |
      | Foto de Perfil  | Visible     |