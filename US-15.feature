# Tipo: UI/API
Feature: Historial y Visualización de Comprobantes de Pago
  Como administrador de RRHH, quiero acceder a un histórico de todas las facturas pagadas con detalles como fecha, monto y método de pago para llevar un control financiero claro y ordenado de los gastos relacionados con la suscripción.

  Background:
    Given que el administrador ingresa a la vista del módulo "Facturación" de SoftWork

  Scenario: Consulta organizada del histórico cronológico de pagos de la empresa
    When hace clic en la opción de navegación "Historial de pagos"
    Then el sistema renderiza una tabla con la lista de comprobantes comerciales:
      | numero_factura | fecha_emision | monto_cobrado | metodo_empleado | estado_pago |
      | FAC-2026-001   | 01/05/2026    | $99.00        | Visa **** 7890  | Pagado      |
      | FAC-2026-002   | 01/06/2026    | $99.00        | Visa **** 7890  | Pagado      |

  Scenario: Generación y descarga en formato PDF de un comprobante de cobro seleccionado
    Given que se despliega el detalle de la factura con código de ID "FAC-2026-002"
    When presiona el botón interactivo de descarga "Descargar comprobante"
    Then el servidor compila y genera un archivo binario de tipo extensión ".pdf"
    And el documento descargado contiene la siguiente estructura de metadatos:
      | campo_pdf       | valor_verificable                |
      | RUC Emisor      | 20123456789                      |
      | Razón Social    | SoftWork S.A.C.                  |
      | Total Factura   | 99.00 USD                        |