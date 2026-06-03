# Tipo: UI
Feature: Comparativa de Planes de Suscripción y Tarifas
  Como administrador de RRHH, quiero acceder a una tabla comparativa de planes y precios para tomar una decisión informada sobre qué nivel de servicio (básico, profesional o enterprise) es el más rentable para el tamaño de mi plantilla.

  Background:
    Given que el administrador de RRHH ingresa a la sección de precios y tarifas

  Scenario: Comparación en paralelo de planes y beneficios
    When visualiza la tabla comparativa de ofertas en la pantalla
    Then el sistema muestra los costos y los desgloses según las siguientes especificaciones:
      | plan        | costo_mensual | costo_anual | limite_usuarios | acceso_analiticas |
      | Básico      | $49.00        | $468.00     | 50              | No                |
      | Profesional | $99.00        | $948.00     | 200             | Sí                |
      | Enterprise  | Personalizado | Contactar   | Ilimitado       | Avanzado          |

  Scenario Outline: Selección de un plan de servicio específico
    When hace clic en la opción "Seleccionar plan" para el nivel "<plan>"
    Then el sistema redirige al usuario hacia la ruta de destino "<url_destino>"
    And la acción desencadenada corresponde al tipo "<accion>"
    Examples:
      | plan        | url_destino          | accion              |
      | Básico      | /registro?plan=basic | Registro de cuenta  |
      | Profesional | /registro?plan=pro   | Registro de cuenta  |
      | Enterprise  | /contacto?plan=ent   | Contacto comercial  |