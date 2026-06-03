# Tipo: UI/API
Feature: Dashboard Global de Indicadores de Bienestar
  Como gerente de RRHH, quiero ver un panel resumen con los principales indicadores de clima y felicidad de toda la organización para tener una visión holística del estado de la empresa cada mañana.

  Background:
    Given que un usuario con rol "Gerente de RRHH" ha iniciado sesión en la plataforma

  Scenario: Carga inicial exitosa del panel ejecutivo analítico global
    When navega hacia el módulo principal de "Analíticas de Bienestar"
    Then la interfaz carga y renderiza los siguientes widgets de gráficos informativos:
      | widget_id | tipo_grafico | kpi_medido                  | precision_actual |
      | W-01      | Gauges       | Índice de Felicidad Global  | 98.5%            |
      | W-02      | Line Chart   | Niveles de Estrés Semanal   | 99.0%            |
      | W-03      | Bar Chart    | Ratio de Participación     | 100%             |

  Scenario: Sincronización y actualización en tiempo real de los datos del panel
    Given que el panel se encuentra cargado mostrando un índice de participación del "65%"
    When el servidor central notifica el ingreso de las siguientes muestras de datos:
      | origen_muestreo         | volumen_respuestas | valor_impacto |
      | Encuestas de Pulso Diaria| 45 nuevas entradas | +5%           |
    Then los gráficos del dashboard global se actualizan asíncronamente en pantalla
    And el widget "Ratio de Participación" refleja el nuevo porcentaje total de "70%"