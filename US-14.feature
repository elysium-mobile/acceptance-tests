# Tipo: UI/Integración
Feature: Configuración de Métodos de Pago y Facturación Automática
  Como responsable financiero de la cuenta, quiero agregar o actualizar tarjetas de crédito asociadas para asegurar que el servicio no se interrumpa por fallos en el cobro recurrente de la suscripción.

  Background:
    Given que el usuario financiero se encuentra en la pestaña de "Métodos de Pago"

  Scenario: Adición exitosa de una nueva tarjeta bancaria como método por defecto
    When ingresa los datos de la nueva tarjeta de crédito en el formulario cifrado:
      | numero_tarjeta     | fecha_expiracion | cvc | titular_cuenta |
      | 4557881234567890   | 12/29            | 123 | Carlos Mendoza |
    And guarda la tarjeta ingresada marcando la casilla "Establecer como predeterminada"
    Then la pasarela realiza un cargo de validación de $0.00 al banco emisor
    And la lista de métodos de pago se actualiza con los siguientes estados:
      | tarjeta_mascarada | tipo_franquicia | condicion_pago |
      | **** 7890         | Visa            | Predeterminado |

  Scenario: Modificación de la tarjeta predeterminada guardada en la cuenta corporativa
    Given que la cuenta tiene las siguientes tarjetas de crédito registradas:
      | id_tarjeta | mascara   | estado_actual   |
      | T01        | **** 7890 | Predeterminado  |
      | T02        | **** 1122 | Alternativo     |
    When selecciona la tarjeta con id "T02" y presiona la opción "Hacer Predeterminada"
    Then el sistema de facturación reasigna las prioridades de cobro recurrente
    And la tarjeta con máscara "**** 1122" pasa a tener la condición de "Predeterminado"