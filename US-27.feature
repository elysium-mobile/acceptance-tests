# Tipo: UI/API
Feature: Reacciones y Votación de Contenido Relevante
  Como empleado, quiero votar positivamente las publicaciones que me resulten útiles para que el mejor contenido suba a las posiciones destacadas y sea más fácil de encontrar por otros.

  Background:
    Given que el colaborador está examinando las publicaciones en la vista del muro

  Scenario: Incremento del contador al reaccionar positivamente a un post útil
    When presiona el icono interactivo de interacción "Voto positivo" en el post "POST-777"
    Then la API registra la votación del usuario para evitar duplicidad de registros
    And la interfaz actualiza el contador visible según los siguientes valores:
      | id_publicacion | contador_anterior | contador_actualizado |
      | POST-777       | 14 votos          | 15 votos             |

  Scenario: Promoción automática de publicaciones al superar el umbral de popularidad
    Given que el post "POST-777" cuenta actualmente con una reputación de "49 votos"
    When un usuario hace clic en el botón de voto elevando el total a "50 votos"
    Then el backend detecta que la publicación ha alcanzado el umbral crítico configurado
    And reubica de forma dinámica la publicación dentro del siguiente contenedor:
      | contenedor_ui           | prioridad_ordenamiento | visibilidad |
      | Muro de Destacados      | Alta / Top de Línea    | Global      |