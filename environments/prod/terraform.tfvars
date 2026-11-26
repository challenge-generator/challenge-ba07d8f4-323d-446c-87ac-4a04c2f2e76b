# ==============================================================================
# Variables de entorno para el ambiente de PRODUCCIÓN
# ==============================================================================
# Este archivo contiene la configuración específica para el entorno de producción.
# Los valores aquí definidos son para producción real - mantener alta seguridad.

# ------------------------------------------------------------------------------
# Configuración general del ambiente
# ------------------------------------------------------------------------------
environment_name     = "production"
environment_short    = "prod"
region               = "us-east-1"

# Configuración de producción - sin debug
enable_debug_mode    = false
enable_verbose_logs  = false

# ------------------------------------------------------------------------------
# Configuración de análisis de código (p1)
# ------------------------------------------------------------------------------
analysis_config = {
  enabled              = true
  scan_depth           = "deep"
  include_test_coverage = true
  generate_report      = true
  report_format        = "json"
  output_path          = "/var/reports/analysis-prod"
  
  # Principios de código limpio a verificar - todos activos en producción
  clean_code_principles = {
    kss  = true   # Keep It Simple, Stupid
    solid = true  # Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion
    yagni = true  # You Aren't Gonna Need It
    dry   = true  # Don't Repeat Yourself
  }
  
  # Niveles de severidad para violaciones - más estrictos en producción
  violation_severity = {
    critical = "error"
    high     = "error"
    medium   = "warning"
    low      = "info"
  }
}

# ------------------------------------------------------------------------------
# Configuración de refactorización (p2)
# ------------------------------------------------------------------------------
refactoring_config = {
  enabled              = true
  auto_apply           = false  # Nunca aplicar automáticamente en producción
  create_backup        = true
  backup_path          = "/var/backups/prod"
  
  # Estrategias de refactorización habilitadas
  strategies = {
    extract_variables   = true
    extract_functions   = true
    rename_resources    = true
    modularize_code     = true
    consolidate_locals  = true
  }
  
  # Estado de refactorización - iniciar en cero
  status = {
    total_files_scanned   = 0
    files_refactored      = 0
    violations_fixed      = 0
    last_refactoring_date = ""
  }
}

# ------------------------------------------------------------------------------
# Configuración de mapeo de errores (p3)
# ------------------------------------------------------------------------------
error_handling_config = {
  enabled              = true
  generate_error_map   = true
  output_path          = "/var/reports/errors-prod"
  
  # Categorías de errores a mapear - todas activas
  error_categories = {
    syntax_errors       = true
    validation_errors   = true
    resource_errors     = true
    provider_errors     = true
    state_errors        = true
    permission_errors   = true
  }
  
  # Niveles de error - más estrictos en producción
  error_levels = {
    critical = "fail-build"
    high     = "fail-build"
    medium   = "warn-developer"
    low      = "log-and-continue"
  }
}

# ------------------------------------------------------------------------------
# Configuración de documentación (p4)
# ------------------------------------------------------------------------------
documentation_config = {
  enabled              = true
  auto_generate        = true
  output_path          = "/var/docs/prod"
  
  # Secciones de documentación a generar - todas activas
  sections = {
    architecture      = true
    modules           = true
    variables         = true
    outputs           = true
    dependencies      = true
    usage_examples    = true
    troubleshooting   = true
  }
  
  # Formato de documentación - producción usa formato más estructurado
  format = {
    main_format       = "markdown"
    include_diagrams  = true
    include_code_examples = true
  }
  
  # Principios documentados
  principles_documented = {
    clean_code = true
    solid      = true
    kiss       = true
    yagni      = true
    dry        = true
  }
}

# ------------------------------------------------------------------------------
# Configuración de presentación (p5)
# ------------------------------------------------------------------------------
presentation_config = {
  enabled              = true
  generate_slides      = true
  output_path          = "/var/presentations/prod"
  
  # Estructura de la presentación - versión de producción
  structure = {
    title             = "DevSecOps: Principios de Código Limpio en IaC - Producción"
    subtitle          = "Implementación en Entorno Productivo"
    sections = [
      "Resumen ejecutivo",
      "Arquitectura limpia aplicada",
      "Resultados del análisis",
      "Cambios implementados",
      "Métricas de calidad",
      "Lecciones aprendidas",
      "Próximos pasos"
    ]
  }
  
  # Formato de presentación
  format = {
    type              = "reveal.js"
    theme             = "white"
    include_animations = false
    code_highlighting = true
  }
  
  # Metadatos - audiencia ejecutiva en producción
  metadata = {
    audience          = "equipo técnico y gestión"
    duration_minutes  = 30
    include_exercises = false
  }
}

# ------------------------------------------------------------------------------
# Configuración de pipeline CI/CD
# ------------------------------------------------------------------------------
pipeline_config = {
  enabled              = true
  auto_plan            = true
  auto_apply           = false  # Requiere aprobación en producción
  require_approval     = true
  
  # Stages del pipeline - todos activos en producción
  stages = {
    validate           = true
    plan               = true
    security_scan      = true
    test               = true
    apply              = true
  }
  
  # Configuración de calidad - más estricta en producción
  quality_gates = {
    min_coverage       = 85
    max_critical_issues = 0
    max_high_issues    = 2
    block_on_fail      = true
  }
}

# ------------------------------------------------------------------------------
# Configuración de seguridad - PRODUCCIÓN
# ------------------------------------------------------------------------------
security_config = {
  enable_secret_scanning = true
  enable_dependency_scan = true
  enable_terraform_validate = true
  
  # Reglas de seguridad - máxima seguridad en producción
  security_rules = {
    no_plain_secrets     = true
    encrypted_state      = true   # Estado encriptado en producción
    restrict_iam_actions = true   # Restringido en producción
  }
  
  # Configuración de auditoría
  audit_config = {
    enable_audit_logging = true
    audit_retention_days = 90
    enable_cloudtrail    = true
  }
}

# ------------------------------------------------------------------------------
# Configuración de observabilidad - PRODUCCIÓN
# ------------------------------------------------------------------------------
observability_config = {
  enable_logging     = true
  log_level          = "info"
  enable_metrics     = true
  enable_tracing     = true
  
  # Destinos de logs - producción envía a sistemas centralizados
  log_destinations = {
    console          = false
    file             = true
    file_path        = "/var/log/terraform/prod.log"
    cloudwatch       = true
    s3_archive       = true
  }
  
  # Alertas
  alerts = {
    enable_error_alerts    = true
    enable_cost_alerts     = true
    enable_security_alerts = true
  }
}

# ------------------------------------------------------------------------------
# Configuración de recursos de infraestructura - PRODUCCIÓN
# ------------------------------------------------------------------------------
infrastructure_config = {
  # Configuración de red - producción usa CIDR más restrictivo
  network = {
    vpc_cidr           = "172.16.0.0/16"
    availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]
    public_subnets     = ["172.16.1.0/24", "172.16.2.0/24", "172.16.3.0/24"]
    private_subnets    = ["172.16.10.0/24", "172.16.20.0/24", "172.16.30.0/24"]
    enable_vpc_flow_logs = true
  }
  
  # Configuración de compute - producción usa instancias más potentes
  compute = {
    instance_type      = "t3.large"
    min_instances      = 2
    max_instances      = 10
    autoscaling_enabled = true
    scaling_metric     = "cpu_utilization"
    scaling_target     = 70
  }
  
  # Configuración de almacenamiento - producción con redundancia
  storage = {
    enable_s3          = true
    s3_bucket_prefix   = "prod-clean-code"
    s3_versioning      = true
    s3_replication     = true
    enable_dynamodb    = true
    dynamodb_mode      = "provisioned"
    dynamodb_read_capacity  = 10
    dynamodb_write_capacity = 10
  }
  
  # Configuración de alta disponibilidad
  ha_config = {
    enable_multi_az        = true
    enable_load_balancer   = true
    enable_rds             = true
    backup_retention_days  = 30
  }
}

# ------------------------------------------------------------------------------
# Configuración de recuperación ante desastres
# ------------------------------------------------------------------------------
disaster_recovery_config = {
  enabled              = true
  backup_frequency     = "daily"
  retention_days       = 30
  enable_cross_region  = true
  recovery_point_objective = 24  # horas
  recovery_time_objective   = 4  # horas
}