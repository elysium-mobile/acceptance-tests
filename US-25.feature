# Tipo: UI/API
Feature: Publicación de Casos y Consultas en el Foro
  Como empleado, quiero crear nuevas publicaciones de texto o imágenes en el muro compartido para pedir consejos a mis colegas o compartir noticias positivas que refuercen la cultura de equipo.

  Background:
    Given que el empleado tiene abierto el editor de texto de la sección "Nueva publicación"

  Scenario: Publicación exitosa de un caso con contenido adecuado en el muro
    When ingresa la información de la publicación con los siguientes campos:
      | caja_texto_contenido                                     | etiquetas_asociadas |
      | ¿Qué estrategias recomiendan para mitigar el estrés?     | #Consejos #Estrés   |
    And hace clic en el control de publicación "Enviar"
    Then el sistema aprueba el contenido validando las reglas normativas básicas
    And la publicación aparece en la primera línea de visualización cronológica del foro

  Scenario Outline: Intento fallido de publicación debido a anomalías o infracciones
    When ingresa contenido que viola las condiciones establecidas: "<texto_publicacion>"
    And intenta confirmar el envío presionando el botón "Enviar"
    Then el sistema bloquea el registro de la publicación en la base de datos
    And despliega un mensaje informativo indicando la causa: "<mensaje_error_esperado>"
    Examples:
      | texto_publicacion                        | mensaje_error_esperado                     |
      |                                          | Error: La publicación no puede estar vacía.|
      | PalabrasOfensivasContraLaEmpresaYEquipo  | Error: Contenido bloqueado por lenguaje.   |