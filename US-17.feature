# Tipo: API/Integración
Feature: Notificación de Errores de Pago en Tiempo Real
  Como responsable de la cuenta corporativa, quiero recibir una notificación inmediata si un cobro es rechazado por el banco, para poder corregir el problema de pago antes de que el acceso de los empleados sea suspendido.

  Background:
    Given que el administrador de la cuenta corporativa está monitoreando la pasarela de pagos

  Scenario: Envío de alertas multicanal automatizadas ante un fallo de cobro bancario
    Given que la pasarela de pagos reporta un error de transacción a la API de SoftWork
    When el motor de eventos procesa la falla de procesamiento bancario:
      | id_error | codigo_error_pasarela | descripcion_error |
      | ERR-402  | card_declined         | Fondos Insuficientes |
    Then el sistema despacha de forma automatizada las siguientes alertas en paralelo:
      | canal_alerta | destinatario              | tipo_contenido       |
      | Email        | rrhh.admin@innovasol.com  | Correo Urgente       |
      | Push Notification| ID_Admin_Dispositivo| Alerta Crítica App   |

  Scenario: Acceso al detalle instructivo de la alerta de pago fallido recibida
    Given que el administrador recibe y abre la notificación push por cobro rechazado
    When la aplicación móvil despliega el mensaje de error informativo en el dispositivo
    Then la pantalla visualiza el desglose de los pasos de resolución del incidente:
      | boton_accion         | redireccion_ruta      | descripcion_paso                  |
      | Actualizar Tarjeta   | /billing/payment-methods| Reemplazar tarjeta de pago actual |
      | Contactar Soporte    | /support/ticket       | Abrir chat de ayuda financiera    |