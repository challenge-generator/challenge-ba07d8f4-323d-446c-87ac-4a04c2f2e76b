# ==============================================================================
# Variables de entorno para el ambiente de DESARROLLO
# ==============================================================================
# Este archivo contiene la configuración específica para el entorno de desarrollo.
# NO contiene secretos reales - usar valores de prueba y configuración local.

# ------------------------------------------------------------------------------
# Configuración general del ambiente
# ------------------------------------------------------------------------------
environment_name     = "development"
environment_short    = "dev"
region               = "us-east-1"

# Habilitar características de desarrollo
enable_debug_mode    = true
enable_verbose_logs  = true

# ------------------------------------------------------------------------------
# Configuración de análisis de código (p1)
# ------------------------------------------------------------------------------
analysis_config = {
  enabled              = true
  scan_depth           = "standard"
  include_test_coverage = true
  generate_report      = true
  report_format        = "html"
  output_path          = "./reports/analysis-dev"
  
  # Principios de código limpio a verificar
  clean_code_principles = {
    kss  = true   # Keep It Simple, Stupid
    solid = true  # Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion
    yagni = true  # You Aren't Gonna Need It
    dry   = true  # Don't Repeat Yourself
  }
  
  # Niveles de severidad para violaciones
  violation_severity = {
    critical = "error"
    high     = "warning"
    medium   = "info"
    low      = "suggestion"
  }
}

# ------------------------------------------------------------------------------
# Configuración de refactorización (p2)
# ------------------------------------------------------------------------------
refactoring_config = {
  enabled              = true
  auto_apply           = false  # En dev, revisar manualmente
  create_backup        = true
  backup_path          = "./backups/dev"
  
  # Estrategias de refactorización habilitadas
  strategies = {
    extract_variables   = true
    extract_functions   = true
    rename_resources    = true
    modularize_code     = true
    consolidate_locals  = true
  }
  
  # Estado de refactorización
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
  output_path          = "./reports/errors-dev"
  
  # Categorías de errores a mapear
  error_categories = {
    syntax_errors       = true
    validation_errors   = true
    resource_errors     = true
    provider_errors     = true
    state_errors        = true
    permission_errors   = true
  }
  
  # Niveles de error
  error_levels = {
    critical = "fail-build"
    high     = "warn-developer"
    medium   = "log-and-continue"
    low      = "informational"
  }
}

# ------------------------------------------------------------------------------
# Configuración de documentación (p4)
# ------------------------------------------------------------------------------
documentation_config = {
  enabled              = true
  auto_generate        = true
  output_path          = "./docs/dev"
  
  # Secciones de documentación a generar
  sections = {
    architecture      = true
    modules           = true
    variables         = true
    outputs           = true
    dependencies      = true
    usage_examples    = true
    troubleshooting   = true
  }
  
  # Formato de documentación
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
  output_path          = "./presentations/dev"
  
  # Estructura de la presentación
  structure = {
    title             = "DevSecOps: Principios de Código Limpio en IaC"
    subtitle          = "Fase de Desarrollo - Revisión de Conceptos"
    sections = [
      "Introducción a Código Limpio",
      "Principios SOLID aplicados a Terraform",
      "Análisis del código actual",
      "Propuestas de refactorización",
      "Demo en entorno de desarrollo",
      "Preguntas y discusión"
    ]
  }
  
  # Formato de presentación
  format = {
    type              = "reveal.js"
    theme             = "black"
    include_animations = true
    code_highlighting = true
  }
  
  # Metadatos
  metadata = {
    audience          = "desarrolladores"
    duration_minutes  = 45
    include_exercises = true
  }
}

# ------------------------------------------------------------------------------
# Configuración de pipeline CI/CD
# ------------------------------------------------------------------------------
pipeline_config = {
  enabled              = true
  auto_plan            = true
  auto_apply           = false
  require_approval     = false
  
  # Stages del pipeline
  stages = {
    validate           = true
    plan               = true
    security_scan      = true
    test               = true
    apply              = false
  }
  
  # Configuración de calidad
  quality_gates = {
    min_coverage       = 70
    max_critical_issues = 0
    max_high_issues    = 5
    block_on_fail      = false
  }
}

# ------------------------------------------------------------------------------
# Configuración de seguridad
# ------------------------------------------------------------------------------
security_config = {
  enable_secret_scanning = true
  enable_dependency_scan = true
  enable_terraform_validate = true
  
  # Reglas de seguridad
  security_rules = {
    no_plain_secrets     = true
    encrypted_state      = false  # Local en dev
    restrict_iam_actions = false  # Más permisivo en dev
  }
}

# ------------------------------------------------------------------------------
# Configuración de observabilidad
# ------------------------------------------------------------------------------
observability_config = {
  enable_logging     = true
  log_level          = "debug"
  enable_metrics     = true
  enable_tracing     = false
  
  # Destinos de logs
  log_destinations = {
    console          = true
    file             = true
    file_path        = "./logs/dev/terraform.log"
  }
}

# ------------------------------------------------------------------------------
# Configuración de recursos de infraestructura
# ------------------------------------------------------------------------------
infrastructure_config = {
  # Configuración de red
  network = {
    vpc_cidr           = "10.0.0.0/16"
    availability_zones = ["us-east-1a", "us-east-1b"]
    public_subnets     = ["10.0.1.0/24", "10.0.2.0/24"]
    private_subnets    = ["10.0.10.0/24", "10.0.20.0/24"]
  }
  
  # Configuración de compute
  compute = {
    instance_type      = "t3.medium"
    min_instances      = 1
    max_instances      = 3
    autoscaling_enabled = false
  }
  
  # Configuración de almacenamiento
  storage = {
    enable_s3          = true
    s3_bucket_prefix   = "dev-clean-code"
    enable_dynamodb    = true
    dynamodb_mode      = "pay-per-request"
  }
}