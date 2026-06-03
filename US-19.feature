# Tipo: UI
Feature: Segmentación de Análisis por Departamento o Área
  Como líder de área, quiero filtrar las métricas de clima laboral específicamente por mi departamento, para entender las problemáticas locales de mi equipo sin que se mezclen con los datos de otras áreas.

  Background:
    Given que el líder de área está interactuando con el tablero de control de analíticas

  Scenario: Aplicación de filtros de área para aislamiento de métricas locales
    When selecciona la opción del menú de filtros laterales según el departamento:
      | filtro_categoria | valor_seleccionado |
      | Departamento     | Tecnología         |
    And aplica el filtro presionando "Actualizar Vista"
    Then todos los componentes de datos se recalculan de manera aislada en la vista
    And el panel muestra de forma exclusiva los registros del área de "Tecnología"

  Scenario: Comparación de rendimiento de clima laboral entre múltiples departamentos
    When selecciona simultáneamente los siguientes departamentos en la configuración:
      | departamento_a | departamento_b |
      | Tecnología     | Operaciones    |
    And ejecuta la acción "Comparar Áreas" desde el panel de control
    Then el sistema genera componentes visuales paralelos de comparación:
      | eje_grafico | metrica_tecnologia | metrica_operaciones |
      | Felicidad   | 78%                | 82%                 |
      | Estrés      | 45%                | 30%                 |