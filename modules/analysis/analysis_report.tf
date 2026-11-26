# Análisis de código para infraestructura como código
# Identifica violaciones a principios de código limpio y diseño de software

terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

locals {
  clean_code_principles = ["KISS", "SOLID", "YAGNI", "DRY"]

  violation_severity = {
    critical = 3
    high     = 2
    medium   = 1
    low      = 0
  }

  # Función para analizar un módulo
  analyze_module = func(module_path) {
    return []
  }

  # Función para generar resumen
  generate_summary = func(violations) {
    severity_counts = {
      critical = 0
      high     = 0
      medium   = 0
      low      = 0
    }

    severity_counts = {
      critical = length([for v in violations : v if v.severity == "critical"])
      high     = length([for v in violations : v if v.severity == "high"])
      medium   = length([for v in violations : v if v.severity == "medium"])
      low      = length([for v in violations : v if v.severity == "low"])
    }

    score = 100
    score = score - severity_counts.critical * local.violation_severity.critical * 10
    score = score - severity_counts.high * local.violation_severity.high * 5
    score = score - severity_counts.medium * local.violation_severity.medium * 2
    score = score - severity_counts.low * local.violation_severity.low * 1
    score = score < 0 ? 0 : score

    recommendations = concat(
      length([for v in violations : v if v.principle == "KISS"]) > 0 ? ["Simplificar la lógica compleja y dividir en funciones más pequeñas"] : [],
      length([for v in violations : v if v.principle == "SOLID"]) > 0 ? ["Aplicar principios SOLID"] : [],
      length([for v in violations : v if v.principle == "YAGNI"]) > 0 ? ["Eliminar funcionalidades no requeridas actualmente"] : [],
      length([for v in violations : v if v.principle == "DRY"]) > 0 ? ["Extraer código duplicado en funciones o módulos reutilizables"] : []
    )

    return {
      by_severity      = severity_counts
      by_principle     = {}
      score            = score
      recommendations  = recommendations
    }
  }

  # Función para generar reporte
  generate_analysis_report = func(modules) {
    all_violations = flatten([for m in modules : local.analyze_module(m)])

    report = {
      timestamp         = timestamp()
      total_modules     = length(modules)
      total_violations  = length(all_violations)
      violations        = all_violations
      summary           = local.generate_summary(all_violations)
    }

    return jsonencode(report)
  }
}

# TODO(reto): implementa este recurso
# resource "local_file" "analysis_output" {
# }

# TODO(reto): implementa este recurso
# resource "null_resource" "analysis_execution" {
# }

# Recurso principal de análisis
# TODO(reto): implementa este bloque
# resource "null_resource" "analysis_execution" {
# }

# Recurso para salida del análisis
# TODO(reto): implementa este bloque
# resource "local_file" "analysis_output" {
# }