# Tipo: UI
Feature: Filtrado de Discusiones por Etiquetas Temáticas
  Como usuario buscando información específica, quiero filtrar el contenido del muro por etiquetas (ej. #Sugerencias, #Eventos, #Dudas) para encontrar rápidamente conversaciones relacionadas con mis intereses.

  Background:
    Given que el usuario se encuentra visualizando la nube lateral de etiquetas del foro

  Scenario: Filtrado selectivo del muro por una única etiqueta específica
    When hace clic sobre la etiqueta interactiva de interés con valor "#Sugerencias"
    Then el sistema limpia las publicaciones genéricas no relacionadas del feed
    And muestra exclusivamente los posts que cumplen con los criterios de selección:
      | etiqueta_requerida | id_post_valido | estado_filtro |
      | #Sugerencias       | POST-012       | Coincide      |
      | #Sugerencias       | POST-089       | Coincide      |

  Scenario: Aplicación combinada de múltiples filtros temáticos simultáneos
    When selecciona y activa de manera conjunta el siguiente arreglo de etiquetas:
      | etiqueta_01   | etiqueta_02   | operador_logico |
      | #Eventos      | #Dudas        | OR              |
    And ejecuta la acción de refresco de búsqueda del foro
    Then el muro carga de manera unificada las publicaciones que contienen al menos un tag:
      | id_post  | etiquetas_detectadas  |
      | POST-301 | #Eventos, #Oficina    |
      | POST-302 | #Dudas, #Soporte      |