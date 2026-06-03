# Tipo: UI/API
Feature: Participación mediante Comentarios en Hilos Existentes
  Como usuario del foro, quiero comentar en las publicaciones de otros compañeros para aportar soluciones a sus dudas o entablar diálogos constructivos sobre temas de la oficina.

  Background:
    Given que el usuario está visualizando el detalle del hilo de la publicación "POST-555"

  Scenario: Registro y adición exitosa de un comentario explicativo en el hilo
    When redacta una opinión en el campo de texto interactivo:
      | contenido_comentario                               | identidad_envio |
      | Totalmente de acuerdo, sugiero pausas de 5 min.    | Nombre Real     |
    And presiona el control de interfaz "Comentar"
    Then el sistema acopla el mensaje secuencialmente debajo del post primario
    And se visualiza la respuesta asociada al perfil real del colaborador firmante

  Scenario: Despacho automatizado de notificaciones al recibir respuestas en el foro
    Given que un segundo colaborador decide participar en el mismo hilo de discusión
    When ingresa un nuevo comentario utilizando la siguiente estructura de datos:
      | id_comentario | id_hilo_padre | remitente_anonimo |
      | COM-990       | POST-555      | Anonymous_User_4  |
    Then el motor de SoftWork envía una notificación en tiempo real al autor original
    And el mensaje emergente contiene: "Alguien ha respondido a tu hilo de participación."