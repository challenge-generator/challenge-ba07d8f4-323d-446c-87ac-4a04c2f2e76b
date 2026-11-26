output "analysis_report_path" {
  description = "Ruta del informe de análisis generado"
  value       = var.output_path
}

output "analysis_timestamp" {
  description = "Marca de tiempo del análisis"
  value       = timestamp()
}