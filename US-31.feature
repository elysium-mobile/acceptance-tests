# Tipo: UI/API
Feature: Recepción de Mensajería de Soporte y Acompañamiento
  Como usuario que ha reportado malestar, quiero recibir mensajes privados y recursos de apoyo de parte de RRHH para sentirme escuchado y recibir orientación sobre cómo manejar situaciones de estrés.

  Background:
    Given que el departamento de RRHH ha redactado un mensaje privado de acompañamiento

  Scenario: Lectura segura de un mensaje directo de apoyo en el entorno privado
    When el colaborador accede a la campana y abre el "Centro de Notificaciones Privadas"
    And selecciona el mensaje de ayuda institucional recibido
    Then la aplicación despliega el contenido en un entorno cifrado libre de fugas de datos:
      | emisor          | asunto_mensaje                 | confidencialidad |
      | Equipo de RRHH  | Estamos aquí para acompañarte | Estricta         |

  Scenario: Acceso a recursos interactivos y enlaces personalizados de bienestar
    Given que el mensaje de apoyo contiene un bloque de recomendaciones preventivas
    When el colaborador hace clic sobre el enlace de recurso titulado "Guía de Manejo de Estrés"
    Then la aplicación abre una sección dedicada que renderiza el siguiente material didáctico:
      | archivo_recurso     | formato_multimedia | tiempo_estimado_lectura |
      | guia_estres_2026.pdf| Documento Digital  | 5 minutos               |
      | audio_relajacion.mp3| Audio Stream       | 3 minutos               |