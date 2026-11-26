variable "target_modules" {
  description = "Lista de módulos a analizar"
  type        = list(string)
  default     = ["modules/refactoring", "modules/error_handling", "modules/documentation", "modules/presentation"]
}

variable "output_path" {
  description = "Ruta donde se generará el informe de análisis"
  type        = string
  default     = "reports/analysis_report.json"
}

variable "include_recommendations" {
  description = "Incluir recomendaciones en el informe"
  type        = bool
  default     = true
}

variable "min_severity" {
  description = "Nivel mínimo de severidad a reportar"
  type        = string
  default     = "low"
  validation {
    condition     = contains(["critical", "high", "medium", "low"], var.min_severity)
    error_message = "La severidad mínima debe ser: critical, high, medium o low."
  }
}