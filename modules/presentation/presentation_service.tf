terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

locals {
  presentation_structure = {
    title       = "Principios de Código Limpio en Infraestructura como Código"
    slides = [
      {
        title  = "Introducción"
        content = "Presentación de los principios de código limpio aplicados a infraestructura como código"
      },
      {
        title  = "KISS - Keep It Simple, Stupid"
        content = "Mantenemos la simplicidad en el código de Terraform"
      },
      {
        title  = "SOLID en Infraestructura"
        content = "Aplicamos los principios SOLID en el diseño de módulos"
      },
      {
        title  = "YAGNI - You Aren't Gonna Need It"
        content = "Implementamos solo lo necesario"
      },
      {
        title  = "DRY - Don't Repeat Yourself"
        content = "Evitamos la duplicación mediante módulos reutilizables"
      },
      {
        title  = "Resultados Obtenidos"
        content = "Mejoras en mantenibilidad y legibilidad del código"
      },
      {
        title  = "Preguntas y Discusión"
        content = "Espacio para preguntas y feedback del equipo"
      }
    ]
  }

  presentation_format = {
    slides_per_section = 1
    duration_minutes   = 30
    audience_level     = "intermediate"
  }
}

# TODO(reto): implementa este bloque
# resource "null_resource" "presentation_preparation" {
# }

# TODO(reto): implementa este bloque
# resource "local_file" "presentation_output" {
# }

output "presentation_output_path" {
  description = "Ruta del archivo de presentación generado"
  value       = null
}

output "presentation_content" {
  description = "Contenido de la presentación"
  value       = null
}

output "presentation_title" {
  description = "Título de la presentación"
  value       = local.presentation_structure.title
}

output "presentation_slides_count" {
  description = "Número de slides en la presentación"
  value       = length(local.presentation_structure.slides)
}

output "presentation_metadata" {
  description = "Metadatos de la presentación"
  value       = local.presentation_format
}