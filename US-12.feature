# Tipo: UI/API
Feature: Control de Cupos y Uso de Licencias Disponibles
  Como administrador de RRHH, quiero visualizar en tiempo real cuántas licencias de empleado he consumido y cuántas me quedan disponibles, para gestionar correctamente el presupuesto y las nuevas contrataciones.

  Background:
    Given que el administrador de RRHH ha iniciado sesión y se encuentra en el "Panel de Control"

  Scenario: Visualización del estado actual de consumo de asientos de licencias
    When ingresa al submódulo específico de "Suscripción y Licencias"
    Then el sistema carga un componente de gráfico con la siguiente relación de uso:
      | licencias_contratadas | licencias_en_uso | licencias_disponibles |
      | 100                   | 99               | 1                     |
    And el indicador de estado muestra el texto "Plan Próximo al Límite"

  Scenario: Alerta restrictiva al intentar exceder el límite de cupos contratados
    Given que el contador de licencias disponibles se encuentra en la siguiente condición:
      | cupos_totales | cupos_usados | cupos_libres |
      | 100           | 100          | 0            |
    When intenta invitar a un nuevo empleado completando la siguiente fila de datos:
      | email_invitado             | area_asignada |
      | n.empleado@innovasol.com   | Finanzas      |
    And presiona el botón "Enviar Invitación de Registro"
    Then el sistema aborta el registro de invitación de la cuenta de empleado
    And despliega una alerta con la opción de enlace "Actualizar Plan de Suscripción"