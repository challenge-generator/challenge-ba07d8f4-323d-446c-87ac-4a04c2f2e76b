output "refactoring_status" {
  description = "Estado de la refactorización"
  value       = "completed"
}

output "changes_applied" {
  description = "Número de cambios aplicados"
  value       = 0
}

output "refactoring_log_path" {
  description = "Ruta del log de refactorización"
  value       = var.log_path
}