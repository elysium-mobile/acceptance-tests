# Tipo: API/Integración
Feature: Envío de Denuncias Confidenciales Cifradas
  Como testigo de una irregularidad grave, quiero enviar una denuncia detallada a través de un buzón cifrado y anónimo para que RRHH investigue el caso sin que mi identidad sea comprometida en ningún momento.

  Background:
    Given que el usuario accede al formulario sensible "Buzón de Denuncias Confidenciales"

  Scenario: Envío exitoso de denuncia cifrada con estricta remoción de metadatos
    When completa los campos del reporte de irregularidad con la siguiente información:
      | categoria_incidente | descripcion_hechos                          | tipo_anonimato       |
      | Acoso Laboral       | Reporte de conductas hostiles recurrentes.  | Cifrado Total Anónimo|
    And hace clic en la acción de envío seguro "Enviar de forma anónima"
    Then el sistema cifra el mensaje utilizando algoritmos criptográficos antes del almacenamiento
    And remueve cualquier metadato de red, dirección IP o cuenta de usuario del remitente
    And genera una confirmación en pantalla con un código de seguimiento único

  Scenario: Confirmación de recepción e inserción segura en el panel de gestión de casos
    Given que la denuncia anónima ha sido enviada de forma satisfactoria por el usuario
    When el sistema de SoftWork procesa la entrega en la bandeja de los gestores de RRHH
    Then la fila del caso se adiciona en el panel de control mostrando los siguientes campos:
      | codigo_seguimiento | fecha_ingreso | estado_ticket | origen_identidad |
      | TKT-ANON-9912      | 02/06/2026    | Nuevo         | No Disponible    |