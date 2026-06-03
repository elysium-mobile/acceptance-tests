# Tipo: UI/API
Feature: Recepción de Sugerencias de Pausas Activas Inteligentes
  Como empleado con altos niveles de estrés detectados por el sistema, quiero recibir sugerencias automáticas de pausas o ejercicios de respiración para reducir mi ansiedad durante la jornada laboral.

  Background:
    Given que el empleado inicia sesión en la aplicación móvil con niveles críticos de estrés detectados

  Scenario: Despliegue proactivo de recomendación de pausa activa ante agotamiento crítico
    Given que el perfil del empleado registra un estado analítico de "Agotamiento Crítico"
    When el usuario inicia una nueva sesión de interacción ingresando a la aplicación móvil
    Then la interfaz bloquea el flujo tradicional de manera sutil desplegando un banner emergente
    And el componente interactivo muestra los siguientes datos recomendados:
      | duracion_ejercicio | tipo_actividad           | enlace_guia                 |
      | 2 minutos          | Ejercicios Respiración   | /wellness/breathing-routine |

  Scenario: Configuración y personalización de las preferencias de pausas inteligentes
    Given que el usuario visualiza una recomendación proactiva de pausa en su pantalla
    When decide hacer clic en la opción de control "Personalizar recomendaciones"
    Then la aplicación despliega un menú de opciones para ajustar los parámetros de entrenamiento:
      | actividad_preferida | frecuencia_alertas | modo_notificacion |
      | Estiramientos Cortos| Cada 4 horas       | Notificación Push |
      | Meditación Guiada   | Una vez al día     | Silencioso Banner |