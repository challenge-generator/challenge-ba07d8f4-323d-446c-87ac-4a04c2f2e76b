variable "project_name" {
  description = "Nombre del proyecto de infraestructura como código"
  type        = string
  default     = "clean-iac-project"
  validation {
    condition     = length(var.project_name) > 0
    error_message = "El nombre del proyecto no puede estar vacío."
  }
}

variable "analysis_depth" {
  description = "Nivel de profundidad del análisis de código (shallow, medium, deep)"
  type        = string
  default     = "medium"
  validation {
    condition     = contains(["shallow", "medium", "deep"], var.analysis_depth)
    error_message = "La profundidad del análisis debe ser: shallow, medium o deep."
  }
}

variable "include_metrics" {
  description = "Incluir métricas de calidad de código en el análisis"
  type        = bool
  default     = true
}

variable "refactoring_level" {
  description = "Nivel de refactorización a aplicar (basic, intermediate, advanced)"
  type        = string
  default     = "intermediate"
  validation {
    condition     = contains(["basic", "intermediate", "advanced"], var.refactoring_level)
    error_message = "El nivel de refactorización debe ser: basic, intermediate o advanced."
  }
}

variable "apply_dry_run" {
  description = "Ejecutar refactorización en modo dry-run sin aplicar cambios"
  type        = bool
  default     = true
}

variable "preserve_semantics" {
  description = "Preservar la semántica original del código durante la refactorización"
  type        = bool
  default     = true
}

variable "error_severity" {
  description = "Nivel mínimo de severidad de errores a reportar (info, warning, error, critical)"
  type        = string
  default     = "warning"
  validation {
    condition     = contains(["info", "warning", "error", "critical"], var.error_severity)
    error_message = "La severidad debe ser: info, warning, error o critical."
  }
}

variable "include_warnings" {
  description = "Incluir advertencias en los reportes de análisis"
  type        = bool
  default     = true
}

variable "doc_format" {
  description = "Formato de documentación a generar (markdown, html, pdf, adoc)"
  type        = string
  default     = "markdown"
  validation {
    condition     = contains(["markdown", "html", "pdf", "adoc"], var.doc_format)
    error_message = "El formato de documentación debe ser: markdown, html, pdf o adoc."
  }
}

variable "include_examples" {
  description = "Incluir ejemplos de código en la documentación generada"
  type        = bool
  default     = true
}

variable "include_diagrams" {
  description = "Incluir diagramas arquitectónicos en la documentación"
  type        = bool
  default     = true
}

variable "presentation_type" {
  description = "Tipo de presentación para comunicar al equipo (slides, workshop, demo)"
  type        = string
  default     = "slides"
  validation {
    condition     = contains(["slides", "workshop", "demo"], var.presentation_type)
    error_message = "El tipo de presentación debe ser: slides, workshop o demo."
  }
}

variable "audience_level" {
  description = "Nivel de audiencia para la presentación (junior, mid, senior, all)"
  type        = string
  default     = "all"
  validation {
    condition     = contains(["junior", "mid", "senior", "all"], var.audience_level)
    error_message = "El nivel de audiencia debe ser: junior, mid, senior o all."
  }
}

variable "include_workshop" {
  description = "Incluir ejercicios prácticos de taller en la presentación"
  type        = bool
  default     = false
}