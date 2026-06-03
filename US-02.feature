# Tipo: UI
Feature: Exploración de Funcionalidades y Módulos Clave
  Como visitante interesado, quiero navegar por una sección detallada de las funcionalidades clave del sistema para evaluar si las herramientas de monitoreo y foros se ajustan a las necesidades de mi departamento de RRHH.

  Background:
    Given que el visitante se encuentra en la sección principal de la landing page

  Scenario: Visualización estructurada de las funcionalidades clave
    When se desplaza hacia abajo hasta la sección de funcionalidades
    Then el sistema renderiza las tarjetas de los siguientes módulos:
      | modulo                | icono            | descripcion_breve                         |
      | Monitoreo de Clima    | chart-bar-icon   | Métricas en tiempo real del equipo.       |
      | Foros Colaborativos   | chat-bubble-icon | Espacios interactivos de debate anónimo.  |
      | Encuestas de Pulso    | heart-icon       | Cuestionarios rápidos de estado anímico.  |

  Scenario Outline: Interacción con el detalle de un módulo específico
    Given que visualizo las tarjetas de funcionalidades del sistema
    When hago clic en el botón de ver detalles de la tarjeta "<modulo>"
    Then se despliega un modal interactivo en pantalla con la siguiente información:
      | titulo_modal   | beneficio_clave   | ejemplo_uso   |
      | <titulo_esper> | <beneficio_esper> | <ejemplo_cmd> |
    Examples:
      | modulo              | titulo_esper        | beneficio_esper              | ejemplo_cmd                      |
      | Monitoreo de Clima  | Monitoreo de Clima  | Reducción de rotación        | Alertas automáticas de churn     |
      | Foros Colaborativos | Foros Colaborativos | Comunicación sin represalias | Publicaciones en modo anónimo    |