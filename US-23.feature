# Tipo: UI
Feature: Personalización de Vistas del Panel de Control
  Como usuario frecuente del dashboard, quiero poder elegir qué widgets analíticos ver primero para enfocarme en las métricas que son prioritarias para mis objetivos trimestrales.

  Background:
    Given que el usuario está visualizando su tablero de control analítico en modo editable

  Scenario: Reordenamiento mediante arrastre y persistencia de widgets en el tablero
    When realiza acciones de arrastre sobre los elementos visuales cambiando su distribución:
      | widget_modificado | posicion_origen | posicion_destino |
      | W-01 (Felicidad)  | Superior Izquierda| Inferior Derecha |
      | W-03 (Churn)      | Inferior Derecha| Superior Izquierda|
    And hace clic en "Guardar Disposición del Panel"
    Then el sistema registra las nuevas coordenadas en el perfil de preferencias de la cuenta
    And mantiene el orden configurado de forma idéntica en la próxima sesión de inicio

  Scenario: Selección selectiva de visibilidad de widgets en la pantalla principal
    When abre la lista de componentes disponibles y edita las casillas de visualización:
      | id_componente | etiqueta_widget       | accion_seleccionada |
      | W-04          | Rotación Proyectada   | Ocultar             |
      | W-05          | Nivel de Ansiedad     | Mostrar             |
    Then el sistema redibuja la interfaz ocultando el indicador "Rotación Proyectada"
    And inserta de manera dinámica el componente de visualización "Nivel de Ansiedad"