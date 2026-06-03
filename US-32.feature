# Tipo: UI/Integración
Feature: Reserva de Sesiones Individuales con Especialistas
  Como empleado que requiere ayuda profesional, quiero agendar una sesión 1 a 1 con un psicólogo o mentor de RRHH viendo sus horarios disponibles para recibir atención personalizada.

  Background:
    Given que el empleado se encuentra en el módulo de agendamiento "Sesiones 1:1"

  Scenario: Agendamiento exitoso de una sesión individual con especialista disponible
    When realiza la selección de los campos del profesional y fecha requerida:
      | especialista_seleccionado | fecha_reserva | bloque_horario   |
      | Dra. Marina Silva (Psic.) | 15/06/2026    | 10:00 - 11:00 AM |
    And confirma la reserva haciendo clic en "Agendar Cita"
    Then el sistema bloquea el espacio en los calendarios de ambos involucrados
    And despacha un recordatorio de confirmación por correo electrónico

  Scenario: Cancelación y liberación oportuna de un horario reservado previamente
    Given que el empleado cuenta con la siguiente reserva registrada en su perfil:
      | id_cita | especialista              | fecha_y_hora             | estado  |
      | CITA-04 | Dra. Marina Silva (Psic.) | 15/06/2026 10:00 AM      | Reservado|
    When pulsa sobre la opción "Cancelar Reserva" y confirma la operación
    Then el sistema modifica el estado del registro a "Cancelado" en la base de datos
    And el bloque de las "10:00 AM" del día "15/06/2026" vuelve a estar disponible para el público