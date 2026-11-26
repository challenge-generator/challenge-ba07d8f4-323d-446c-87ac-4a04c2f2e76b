variable "target_path" {
  description = "Ruta del código a refactorizar"
  type        = string
}

variable "refactoring_strategy" {
  description = "Estrategia de refactorización a aplicar"
  type        = string
  default     = "all"
  validation {
    condition     = contains(["kiss", "solid", "yagni", "dry", "all"], var.refactoring_strategy)
    error_message = "Estrategia debe ser: kiss, solid, yagni, dry o all"
  }
}

variable "log_path" {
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