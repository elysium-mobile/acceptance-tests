# Tipo: UI
Feature: Seguimiento de Evolución de Bienestar Personal
  Como usuario interesado en mi salud mental, quiero ver un gráfico de mi propia evolución emocional mes a mes para identificar patrones de estrés y tomar medidas preventivas en mi vida personal.

  Background:
    Given que el colaborador ha iniciado sesión y se dirige a la sección privada "Mi Progreso"

  Scenario: Visualización del gráfico lineal histórico de evolución de bienestar personal
    When especifica el rango temporal de análisis seleccionando las siguientes opciones:
      | campo_filtro    | valor_seleccionado |
      | Periodo Vista   | Histórico Mensual  |
    Then el sistema procesa los promedios calculados de las encuestas diarias del usuario
    And dibuja en la pantalla una gráfica lineal con la siguiente relación de tendencias:
      | metrica_graficada | promedio_abril_2026 | promedio_mayo_2026 |
      | Felicidad         | 4.5                 | 3.1                |
      | Estrés            | 2.0                 | 4.2                |

  Scenario: Activación de sugerencias proactivas del sistema ante detección de tendencias negativas
    Given que el gráfico de evolución personal registra una caída consecutiva en los indicadores
    When el usuario abre la vista analítica para revisar el cierre de tendencias del mes de "Mayo 2026"
    Then el motor de SoftWork detecta que los niveles cruzaron el umbral crítico de control
    And despliega de forma automática en la base de la pantalla los siguientes accesos:
      | componente_sugerido | descripcion_ayuda                | accion_clic               |
      | Tarjeta de Soporte  | Agendar una sesión con psicólogo| Redirección a Citas 1:1   |