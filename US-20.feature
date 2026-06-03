# Tipo: UI/API
Feature: Identificación Proactiva de Riesgo de Deserción (Churn)
  Como analista de RRHH, quiero visualizar un ranking de departamentos o perfiles con alto riesgo de rotación basado en sus respuestas de bienestar, para intervenir preventivamente y retener el talento.

  Background:
    Given que el analista de RRHH ingresa a la sección del reporte predictivo de deserción

  Scenario: Visualización del ranking priorizado de áreas con criticidad de rotación
    When el motor analítico de SoftWork evalúa el histórico de respuestas negativas continuas
    Then el sistema despliega una lista ordenada según el nivel de riesgo ponderado:
      | posicion_ranking | area_organizacional | nivel_riesgo | tendencia_cambio |
      | 1                | Soporte Técnico     | Crítico (89%)| Ascendente       |
      | 2                | Ventas Retail       | Alto (74%)   | Estable          |

  Scenario: Inspección profunda de los factores detonantes de riesgo en un departamento
    Given que se muestra el listado de áreas críticas en la pantalla del analista
    When selecciona el departamento "Soporte Técnico" para ver los detalles específicos
    Then el sistema abre el panel de desglose mostrando los siguientes factores correlacionados:
      | factor_riesgo_identificado | porcentaje_impacto | nivel_alerta |
      | Sobrecarga Laboral / Estrés| 92%                | Crítico      |
      | Baja Satisfacción Salarial | 68%                | Medio        |