# Tipo: UI/API
Feature: Denuncia de Comportamientos no Éticos en el Foro
  Como miembro de la comunidad, quiero reportar cualquier contenido que considere ofensivo o que viole las normas de convivencia para mantener un space de trabajo seguro y profesional para todos.

  Background:
    Given que el colaborador identifica una publicación inapropiada con código "POST-OBS"

  Scenario: Generación exitosa de un reporte de denuncia de contenido ofensivo
    When selecciona la opción de control "Reportar publicación"
    And completa los campos del formulario indicando los siguientes datos:
      | motivo_seleccionado | justificacion_opcional                    |
      | Lenguaje Ofensivo   | Insultos directos a miembros del equipo.  |
    And confirma el envío de la denuncia
    Then la publicación denunciada se oculta inmediatamente de la vista de ese usuario
    And el sistema despacha una alerta al centro de moderación de RRHH para su revisión

  Scenario: Recepción de notificación de cierre de caso por moderación efectuada
    Given que el equipo de moderadores de RRHH ha procesado y sancionado la denuncia
    When el analista aplica la resolución definitiva de eliminación sobre el post "POST-OBS"
    Then el sistema genera un registro de notificación dirigido al usuario denunciante:
      | id_notificacion | asunto_mensaje                     | estado_resolucion |
      | NOT-REP-12      | Resolución de Reporte de Contenido | Contenido Eliminado|