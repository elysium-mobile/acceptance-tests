# Tipo: UI
Feature: Visualización de la Propuesta de Valor en Landing Page
  Como visitante de la aplicación, quiero visualizar la propuesta de valor de SoftWork de forma clara e impactante al ingresar al sitio, para comprender en segundos cómo el producto puede mejorar el bienestar en mi empresa.

  Background:
    Given que un visitante ingresa a la aplicación web de SoftWork

  Scenario: Vista inicial exitosa de la propuesta de valor
    When la página principal termina de cargar por completo
    Then se muestran los siguientes elementos clave en la pantalla:
      | elemento             | estado  | texto_esperado                                       |
      | Banner Principal     | visible | Mejora el bienestar de tu organización con SoftWork |
      | Botón Llamado Acción | visible | Solicitar Demo                                       |

  Scenario Outline: Diseño responsivo de la landing page según el dispositivo
    When accedo a la landing page desde un dispositivo "<dispositivo>" con resolución "<resolucion>"
    Then el contenido de la propuesta de valor se adapta correctamente
    And el texto mantiene un estado "<estado_legibilidad>"
    Examples:
      | dispositivo | resolucion | estado_legibilidad |
      | Smartphone  | 360x740    | legible            |
      | Tablet      | 768x1024   | legible            |
      | Desktop     | 1920x1080  | legible            |