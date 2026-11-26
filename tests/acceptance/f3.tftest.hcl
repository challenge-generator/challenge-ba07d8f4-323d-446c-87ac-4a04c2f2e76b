mock_provider "aws" {}
mock_provider "null" {}
mock_provider "local" {}

run "test_presentation_service_prepare" {
  command = plan

  assert {
    condition     = length(module.presentation) > 0
    error_message = "PresentationService debe estar disponible"
  }
}

run "test_presentation_service_output" {
  command = plan

  assert {
    condition     = can(module.presentation.output.presentation_output_path)
    error_message = "PresentationService debe generar la presentación"
  }
}

run "test_presentation_service_title" {
  command = plan

  assert {
    condition     = can(module.presentation.output.presentation_title)
    error_message = "PresentationService debe tener un título"
  }
}

run "test_presentation_service_slides" {
  command = plan

  assert {
    condition     = module.presentation.output.presentation_slides_count > 0
    error_message = "PresentationService debe tener slides"
  }
}

run "test_presentation_service_content" {
  command = plan

  assert {
    condition     = can(module.presentation.output.presentation_content)
    error_message = "PresentationService debe tener contenido"
  }
}

run "test_presentation_service_clean_code_principles" {
  command = plan

  assert {
    condition     = can(regex("KISS", module.presentation.output.presentation_content))
    error_message = "PresentationService debe incluir principios KISS"
  }
}

run "test_presentation_service_solid_principles" {
  command = plan

  assert {
    condition     = can(regex("SOLID", module.presentation.output.presentation_content))
    error_message = "PresentationService debe incluir principios SOLID"
  }
}

run "test_presentation_service_yagni_principles" {
  command = plan

  assert {
    condition     = can(regex("YAGNI", module.presentation.output.presentation_content))
    error_message = "PresentationService debe incluir principios YAGNI"
  }
}

run "test_presentation_service_dry_principles" {
  command = plan

  assert {
    condition     = can(regex("DRY", module.presentation.output.presentation_content))
    error_message = "PresentationService debe incluir principios DRY"
  }
}

run "test_presentation_service_team_communication" {
  command = plan

  assert {
    condition     = can(regex("equipo", module.presentation.output.presentation_content))
    error_message = "PresentationService debe comunicar al equipo los principios"
  }
}