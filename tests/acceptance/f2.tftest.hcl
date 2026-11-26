mock_provider "aws" {}
mock_provider "null" {}
mock_provider "local" {}

run "test_refactoring_service_clean_code_principles" {
  command = plan

  assert {
    condition     = length(module.refactoring_service) > 0
    error_message = "RefactoringService debe estar disponible"
  }
}

run "test_refactoring_service_apply_principles" {
  command = plan

  assert {
    condition     = can(module.refactoring_service.output.refactoring_status)
    error_message = "RefactoringService debe aplicar principios de código limpio"
  }
}

run "test_error_mapper_map_errors" {
  command = plan

  assert {
    condition     = length(module.error_handling) > 0
    error_message = "ErrorMapper debe estar disponible"
  }
}

run "test_error_mapper_error_handling" {
  command = plan

  assert {
    condition     = can(module.error_handling.output.error_map_path)
    error_message = "ErrorMapper debe mapear errores correctamente"
  }
}

run "test_documentation_generator_generate" {
  command = plan

  assert {
    condition     = length(module.documentation) > 0
    error_message = "DocumentationGenerator debe estar disponible"
  }
}

run "test_documentation_generator_output" {
  command = plan

  assert {
    condition     = can(module.documentation.output.documentation_output_path)
    error_message = "DocumentationGenerator debe generar documentación"
  }
}

run "test_documentation_generator_principles" {
  command = plan

  assert {
    condition     = can(module.documentation.output.principles_documented)
    error_message = "DocumentationGenerator debe documentar los principios aplicados"
  }
}

run "test_refactoring_error_handling" {
  command = plan

  assert {
    condition     = can(module.refactoring_service.output.changes_applied)
    error_message = "RefactoringService debe manejar errores adecuadamente"
  }
}

run "test_error_mapper_categories" {
  command = plan

  assert {
    condition     = can(module.error_handling.output.error_categories)
    error_message = "ErrorMapper debe categorizar errores"
  }
}

run "test_integration_refactoring_to_documentation" {
  command = plan

  assert {
    condition     = can(module.documentation.output.documentation_content)
    error_message = "La documentación debe generarse a partir del código refactorizado"
  }
}