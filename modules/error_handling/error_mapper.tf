# Mapeador de errores para infraestructura como código
# Mejora la legibilidad y mantenibilidad del manejo de errores

terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

locals {
  error_categories = {
    validation    = "Error de validación"
    syntax        = "Error de sintaxis"
    permission    = "Error de permisos"
    resource      = "Error de recurso"
    network       = "Error de red"
    configuration = "Error de configuración"
    unknown       = "Error desconocido"
  }

  error_levels = {
    critical = 0
    high     = 1
    medium   = 2
    low      = 3
  }

  # Función para categorizar un error
  categorize_error = func(error_log) {
    error_lower = lower(error_log)

    if contains(error_lower, "validation") || contains(error_lower, "validar") {
      return local.error_categories.validation
    }

    if contains(error_lower, "syntax") || contains(error_lower, "sintaxis") || contains(error_lower, "parse") {
      return local.error_categories.syntax
    }

    if contains(error_lower, "permission") || contains(error_lower, "permiso") || contains(error_lower, "access") {
      return local.error_categories.permission
    }

    if contains(error_lower, "resource") || contains(error_lower, "recurso") {
      return local.error_categories.resource
    }

    if contains(error_lower, "network") || contains(error_lower, "conexión") || contains(error_lower, "timeout") {
      return local.error_categories.network
    }

    if contains(error_lower, "config") || contains(error_lower, "configuración") {
      return local.error_categories.configuration
    }

    return local.error_categories.unknown
  }

  # Función para determinar severidad
  determine_severity = func(error_log) {
    error_lower = lower(error_log)

    critical_keywords = ["fatal", "critical", "crash", "panic"]
    high_keywords     = ["error", "fail", "failed", "exception"]
    medium_keywords   = ["warn", "warning", "advertencia"]
    low_keywords      = ["info", "notice", "debug"]

    if length([for k in critical_keywords : k if contains(error_lower, k)]) > 0 {
      return "critical"
    }

    if length([for k in high_keywords : k if contains(error_lower, k)]) > 0 {
      return "high"
    }

    if length([for k in medium_keywords : k if contains(error_lower, k)]) > 0 {
      return "medium"
    }

    return "low"
  }

  # Función para extraer mensaje
  extract_message = func(error_log) {
    parts = split(":", error_log)
    return length(parts) > 1 ? join(":", slice(parts, 1, length(parts))) : error_log
  }

  # Función para extraer ubicación
  extract_location = func(error_log) {
    return {
      file   = "unknown"
      line   = "0"
      column = "0"
    }
  }

  # Función para mapear un solo error
  map_single_error = func(error_log) {
    category  = local.categorize_error(error_log)
    severity  = local.determine_severity(error_log)
    message   = local.extract_message(error_log)
    location  = local.extract_location(error_log)
    suggestion = local.get_suggestion(category, severity)

    return {
      original    = error_log
      category    = category
      severity    = severity
      message     = message
      location    = location
      suggestion  = suggestion
      mapped_at   = timestamp()
    }
  }

  # Función para mapear múltiples errores
  map_errors = func(error_logs) {
    mapped_errors = [for el in error_logs : local.map_single_error(el)]

    category_counts = {}
    severity_counts = {
      critical = 0
      high     = 0
      medium   = 0
      low      = 0
    }

    for _, err in mapped_errors : {
      category = err.category
      severity = err.severity

      category_counts = merge(category_counts, {
        (category) = lookup(category_counts, category, 0) + 1
      })

      severity_counts = merge(severity_counts, {
        (severity) = lookup(severity_counts, severity, 0) + 1
      })
    }

    critical_count = lookup(severity_counts, "critical", 0)
    high_count     = lookup(severity_counts, "high", 0)

    recommendations = concat(
      critical_count > 0 ? ["Revisar inmediatamente los errores críticos"] : [],
      high_count > 0 ? ["Corregir errores de alta prioridad en el próximo sprint"] : [],
      ["Implementar validación en puntos de entrada", "Agregar logs estructurados para mejor trazabilidad"]
    )

    result = {
      total_errors    = length(error_logs)
      mapped_errors   = mapped_errors
      summary         = {
        by_category = category_counts
        by_severity = severity_counts
      }
      recommendations = recommendations
    }

    return jsonencode(result)
  }

  # Función para obtener sugerencia
  get_suggestion = func(category, severity) {
    suggestions = {
      validation    = "Revisar los valores de entrada y agregar validación adicional"
      syntax        = "Corregir la sintaxis del código o configuración"
      permission    = "Verificar los permisos del recurso o usuario"
      resource      = "Revisar la disponibilidad y configuración del recurso"
      network       = "Verificar la conectividad y configuración de red"
      configuration = "Revisar la configuración del sistema o servicio"
      unknown       = "Investigar el origen del error y documentar la solución"
    }

    return lookup(suggestions, category, suggestions.unknown)
  }
}

# TODO(reto): implementa este recurso
# resource "local_file" "error_map_output" {
# }

# TODO(reto): implementa este recurso
# resource "null_resource" "error_mapping_execution" {
# }

# Recurso principal de mapeo de errores
# TODO(reto): implementa este bloque
# resource "null_resource" "error_mapping_execution" {
# }

# Recurso para salida del mapeo de errores
# TODO(reto): implementa este bloque
# resource "local_file" "error_map_output" {
# }