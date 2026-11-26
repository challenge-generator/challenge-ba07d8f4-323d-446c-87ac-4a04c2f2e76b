variable "error_logs" {
  description = "Lista de logs de errores a mapear"
  type        = list(string)
  default     = []
}

variable "output_path" {
  description = "Ruta del archivo de errores mapeados"
  type        = string
  default     = "reports/error_map.json"
}

variable "include_suggestions" {
  description = "Incluir sugerencias de resolución"
  type        = bool
  default     = true
}

variable "group_by_category" {
  description = "Agrupar errores por categoría"
  type        = bool
  default     = true
}