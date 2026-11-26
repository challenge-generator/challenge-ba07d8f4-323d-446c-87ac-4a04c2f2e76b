# Orquestador principal del proyecto de infraestructura como código
# Coordina la ejecución de los módulos de análisis, refactorización, manejo de errores,
# generación de documentación y preparación de presentación

terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

# Variables de configuración del pipeline

variable "target_modules" {
  description = "Módulos objetivo para análisis"
  type        = list(string)
  default     = ["modules/refactoring", "modules/error_handling", "modules/documentation", "modules/presentation"]
}

variable "analysis_output_path" {
  description = "Ruta del reporte de análisis"
  type        = string
  default     = "reports/analysis_report.json"
}

variable "include_recommendations" {
  description = "Incluir recomendaciones en el análisis"
  type        = bool
  default     = true
}

variable "min_severity" {
  description = "Severidad mínima para reportar"
  type        = string
  default     = "low"
}

variable "refactoring_strategy" {
  description = "Estrategia de refactorización a aplicar"
  type        = string
  default     = "all"
}

variable "refactoring_log_path" {
  description = "Ruta del log de refactorización"
  type        = string
  default     = "logs/refactoring.log"
}

variable "backup_enabled" {
  description = "Habilitar respaldo antes de refactorizar"
  type        = bool
  default     = true
}

variable "auto_apply" {
  description = "Aplicar cambios automáticamente"
  type        = bool
  default     = false
}

variable "error_logs" {
  description = "Rutas de logs de errores a procesar"
  type        = list(string)
  default     = []
}

variable "error_output_path" {
  description = "Ruta del mapa de errores"
  type        = string
  default     = "reports/error_map.json"
}

variable "include_suggestions" {
  description = "Incluir sugerencias de corrección"
  type        = bool
  default     = true
}

variable "group_by_category" {
  description = "Agrupar errores por categoría"
  type        = bool
  default     = true
}

# Módulo de análisis de código
module "analysis" {
  source = "./modules/analysis"

  target_modules        = var.target_modules
  output_path           = var.analysis_output_path
  include_recommendations = var.include_recommendations
  min_severity          = var.min_severity
}

# Módulo de refactorización de código
module "refactoring" {
  source = "./modules/refactoring"

  target_path         = "."
  refactoring_strategy = var.refactoring_strategy
  log_path            = var.refactoring_log_path
  backup_enabled      = var.backup_enabled
  auto_apply          = var.auto_apply
}

# Módulo de mapeo de errores
module "error_handling" {
  source = "./modules/error_handling"

  error_logs          = var.error_logs
  output_path         = var.error_output_path
  include_suggestions = var.include_suggestions
  group_by_category   = var.group_by_category
}

# Módulo de generación de documentación
module "documentation" {
  source = "./modules/documentation"
}

# Módulo de preparación de presentación
module "presentation" {
  source = "./modules/presentation"
}

# Recursos de orquestación que dependen de los módulos
resource "null_resource" "orchestration" {
  triggers = {
    analysis_complete     = module.analysis.analysis_report_path
    refactoring_complete  = module.refactoring.refactoring_status
    error_mapping_done    = module.error_handling.error_map_path
    documentation_done    = module.documentation.documentation_output_path
    presentation_done     = module.presentation.presentation_output_path
  }

  provisioner "local-exec" {
    command = "echo 'Pipeline de código limpio completado para ${var.project_name}'"
  }
}

# Archivo de resumen del pipeline
resource "local_file" "pipeline_summary" {
  filename = "${path.root}/pipeline_summary.json"
  content  = jsonencode({
    project_name       = var.project_name
    analysis_report    = module.analysis.analysis_report_path
    analysis_timestamp = module.analysis.analysis_timestamp
    refactoring_log    = module.refactoring.refactoring_log_path
    refactoring_status = module.refactoring.refactoring_status
    error_map          = module.error_handling.error_map_path
    total_errors       = module.error_handling.total_errors_mapped
    error_categories   = module.error_handling.error_categories
    documentation      = module.documentation.documentation_output_path
    documentation_sections = module.documentation.documentation_sections
    presentation       = module.presentation.presentation_output_path
    presentation_title = module.presentation.presentation_title
    presentation_slides = module.presentation.presentation_slides_count
    execution_time     = timestamp()
    status             = "completed"
  })
}