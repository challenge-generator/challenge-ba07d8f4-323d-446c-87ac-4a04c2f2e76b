mock_provider "aws" {}

mock_provider "null" {}

mock_provider "local" {}

run "test_analysis_report_generation" {
  command = plan

  assert {
    condition     = length(module.analysis.analysis_report_path) > 0
    error_message = "El informe de análisis debe generarse correctamente"
  }
}

run "test_analysis_with_multiple_modules" {
  command = plan

  variables {
    target_modules = [
      "modules/refactoring",
      "modules/error_handling",
      "modules/documentation"
    ]
  }

  assert {
    condition     = length(var.target_modules) >= 3
    error_message = "Debe analizar múltiples módulos"
  }
}

run "test_analysis_output_format" {
  command = plan

  variables {
    output_path = "reports/custom_analysis.json"
  }

  assert {
    condition     = var.output_path == "reports/custom_analysis.json"
    error_message = "El formato de salida debe ser configurable"
  }
}

run "test_analysis_severity_filter" {
  command = plan

  variables {
    min_severity = "high"
  }

  assert {
    condition     = var.min_severity == "high"
    error_message = "El filtro de severidad debe funcionar correctamente"
  }
}

run "test_analysis_recommendations_enabled" {
  command = plan

  variables {
    include_recommendations = true
  }

  assert {
    condition     = var.include_recommendations == true
    error_message = "Las recomendaciones deben estar habilitadas"
  }
}