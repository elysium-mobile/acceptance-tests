# Tipo: API
Feature: Exportación de Datos Crudos para Informes Externos
  Como consultor de RRHH, quiero exportar las métricas de clima a un archivo CSV para realizar análisis cruzados con otros sistemas de la empresa (como nómina o desempeño) en herramientas externas como Excel o BI.

  Background:
    Given que el usuario cuenta con los permisos requeridos para la extracción de reportes crudos

  Scenario: Generación exitosa de un archivo de datos estructurados en formato CSV
    When realiza una solicitud de exportación especificando los siguientes parámetros de rango:
      | fecha_inicio | fecha_fin   | formato_salida | variables_incluidas       |
      | 01/05/2026   | 31/05/2026  | CSV            | id_area, kpi_clima, fecha|
    And pulsa el botón de ejecución "Exportar"
    Then el sistema compila un archivo descargable estructurado por comas con extensión ".csv"
    And la descarga del reporte se inicia de forma automatizada en el navegador

  Scenario: Validación de consistencia de la estructura de columnas del reporte generado
    Given que se ha completado la descarga local del archivo de métricas de clima
    When se abre el archivo crudo para la validación de sus encabezados de datos
    Then la primera fila del documento contiene de forma exacta las siguientes columnas de control:
      | columna_01 | columna_02    | columna_03      | columna_04 |
      | timestamp  | depto_codigo  | indice_felicidad| nivel_anx  |