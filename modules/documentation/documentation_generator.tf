terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

locals {
  documentation_sections = {
    introduction      = "Documentación de Código Refactorizado"
    principles        = "Principios de Código Limpio Aplicados"
    changes_summary   = "Resumen de Cambios Realizados"
    justifications    = "Justificaciones de los Cambios"
    recommendations   = "Recomendaciones Futuras"
  }

  documentation_format = {
    markdown = ".md"
    html     = ".html"
    json     = ".json"
  }

  clean_code_principles_documented = [
    "KISS - Keep It Simple, Stupid",
    "SOLID - Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion",
    "YAGNI - You Aren't Gonna Need It",
    "DRY - Don't Repeat Yourself"
  ]
}

# TODO(reto): implementa este bloque
# resource "null_resource" "documentation_generation" {
# }

# TODO(reto): implementa este bloque
# resource "local_file" "documentation_output" {
# }

output "documentation_output_path" {
  description = "Ruta del archivo de documentación generado"
  value       = null
}

output "documentation_content" {
  description = "Contenido de la documentación generada"
  value       = null
}

output "documentation_sections" {
  description = "Secciones incluidas en la documentación"
  value       = local.documentation_sections
}

output "principles_documented" {
  description = "Principios de código limpio documentados"
  value       = local.clean_code_principles_documented
}