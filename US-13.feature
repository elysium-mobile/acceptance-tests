# Tipo: UI/Integración
Feature: Mejora de Plan para Escalabilidad de la Empresa
  Como administrador, quiero realizar un "upgrade" de mi plan actual a uno superior directamente desde la app, para habilitar nuevas funcionalidades analíticas o aumentar el límite de usuarios de forma inmediata.

  Background:
    Given que la empresa cuenta con un plan tipo "Profesional" activo en el sistema

  Scenario: Actualización exitosa de plan mediante pasarela de cobro recurrente
    When el administrador selecciona las siguientes opciones de cambio de plan:
      | plan_destino | costo_diferencial | metodo_pago_guardado |
      | Enterprise   | $50.00            | Visa **** 4321       |
    And hace clic en el botón de confirmación de pago "Aplicar Upgrade"
    Then la pasarela de pago procesa el cobro adicional de forma satisfactoria
    And el sistema actualiza de inmediato el rol de la empresa a plan "Enterprise"
    And se registra una nueva fecha de corte para el ciclo de facturación mensual

  Scenario: Error en el proceso de cobro durante la solicitud de actualización de plan
    When intenta realizar la mejora de plan aplicando los siguientes parámetros:
      | plan_destino | tarjeta_credito_invalida |
      | Enterprise   | Visa **** 9999 (Rechazada)|
    And confirma el procesamiento de la transacción financiera
    Then el sistema financiero de SoftWork revierte la orden de actualización
    And se muestra la alerta en pantalla: "Transacción rechazada por fondos insuficientes."
    And las configuraciones del plan anterior "Profesional" se mantienen intactas