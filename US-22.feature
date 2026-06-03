# Tipo: UI/API
Feature: Alerta Crítica por Anomalías en el Clima Laboral
  Como gerente de RRHH, quiero que el sistema me envíe una alerta automática si detecta una caída drástica y repentina en el índice de satisfacción de un equipo, para investigar posibles conflictos en tiempo real.

  Background:
    Given que el gerente de RRHH está consultando el panel de indicadores de clima laboral

  Scenario: Disparo automático de alerta de prioridad alta ante desplome de indicadores
    Given que la API monitorea los cambios diarios en los índices del equipo "Ventas Retail"
    When el sistema registra el siguiente cambio brusco en las métricas de satisfacción:
      | indice_anterior | indice_actual | porcentaje_caida | intervalo_tiempo |
      | 85 puntos       | 55 puntos     | 35%              | 24 horas         |
    Then el motor de SoftWork genera una alerta crítica automática en la base de datos
    And inyecta una tarjeta de prioridad "Alta" en el panel de control de RRHH

  Scenario: Análisis detallado de causas raíz al interactuar con la alerta del sistema
    Given que el gerente visualiza la alerta crítica del equipo "Ventas Retail" en su consola
    When hace clic sobre la notificación para abrir el desglose de anomalías
    Then el sistema despliega el reporte analítico detallando los siguientes focos probables:
      | categoria_respuesta | volumen_comentarios_negativos | palabra_clave_detectada |
      | Liderazgo           | 18 entradas registradas       | #Conflictos             |
      | Carga Organizativa  | 12 entradas registradas       | #HorasExtras            |