# Tipo: UI
Feature: Navegación Infinita en Muros de Discusión
  Como empleado, quiero desplazarme por el muro de foros y que las publicaciones antiguas se carguen automáticamente para tener una experiencia de navegación fluida sin interrupciones por paginación tradicional.

  Background:
    Given que el empleado se encuentra navegando en el muro de discusión principal de la empresa

  Scenario: Carga asíncrona automática de contenido antiguo al alcanzar el límite inferior
    Given que la interfaz muestra inicialmente el bloque número 1 de publicaciones del foro
    When realiza scroll hacia abajo llegando al píxel límite de la zona inferior de la página
    Then el sistema realiza una llamada asíncrona de recuperación en segundo plano
    And inyecta las siguientes publicaciones adicionales al final del contenedor:
      | id_publicacion_cargada | fecha_publicacion | estado_render |
      | POST-101               | 30/05/2026        | Éxito         |
      | POST-102               | 29/05/2026        | Éxito         |

  Scenario: Visualización del indicador de espera durante retrasos de conexión de red
    Given que la velocidad de respuesta del servidor presenta una latencia mayor a "2000 ms"
    When el usuario realiza scroll inferior continuo para forzar la carga de más contenido
    Then la interfaz muestra de forma temporal un componente spinner en la base del muro:
      | id_componente_ui | estilo_css_aplicado  | texto_alternativo       |
      | scroll-loader    | display: block;      | Cargando más contenido...|