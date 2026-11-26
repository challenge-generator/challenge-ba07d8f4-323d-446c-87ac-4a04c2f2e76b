output "error_map_path" {
  description = "Ruta del archivo de errores mapeados"
  value       = var.output_path
}

output "total_errors_mapped" {
  description = "Total de errores mapeados"
  value       = length(var.error_logs)
}

output "error_categories" {
  description = "Categorías de errores encontradas"
  value       = keys(local.error_categories)
}