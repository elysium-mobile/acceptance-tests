# Tipo: UI/API
Feature: Gestión de Renovación y Cancelación de Servicio
  Como administrador de la suscripción, quiero poder desactivar la auto-renovación de mi plan en cualquier momento, de modo que el servicio finalice al terminar el ciclo pagado sin cargos adicionales no deseados.

  Background:
    Given que la empresa posee una suscripción activa con renovación automática configurada

  Scenario: Cancelación exitosa de la renovación periódica automática del servicio
    When el administrador hace clic en el enlace "Desactivar renovación automática"
    And confirma su elección indicando el motivo en el cuadro de diálogo
    Then el estado de la cuenta en el sistema de facturación se modifica según la tabla:
      | estado_suscripcion | indicador_renovacion | acceso_servicio |
      | No renovable       | Desactivado          | Permitido       |
    And el acceso de los empleados permanece activo hasta la fecha de expiración del ciclo

  Scenario: Reactivación oportuna de la renovación automática antes del cierre de ciclo
    Given que la cuenta corporativa se encuentra actualmente con estado "No renovable"
    And la fecha de expiración del ciclo pagado está fijada para el "30/06/2026"
    When el administrador pulsa en la opción del panel "Reactivar auto-renovación"
    Then el sistema de facturación de SoftWork actualiza las reglas de renovación:
      | estado_suscripcion | proximo_cobro_automatico |
      | Activo             | 01/07/2026               |