# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/analysis/analysis_report.tf` — La pieza p1 (Análisis de código, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/refactoring/refactoring_service.tf` — La pieza p2 (Refactorización de código, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/error_handling/error_mapper.tf` — La pieza p3 (Mapeo de errores, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/documentation/documentation_generator.tf` — La pieza p4 (Generación de documentación, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/presentation/presentation_service.tf` — La pieza p5 (Preparación de presentación, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Herramientas

- **SOLID**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **KISS**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **DRY**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **YAGNI**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/analysis init -backend=false && terraform -chdir=modules/documentation init -backend=false && terraform -chdir=modules/error_handling init -backend=false && terraform -chdir=modules/presentation init -backend=false && terraform -chdir=modules/refactoring init -backend=false && terraform validate && terraform -chdir=modules/analysis validate && terraform -chdir=modules/documentation validate && terraform -chdir=modules/error_handling validate && terraform -chdir=modules/presentation validate && terraform -chdir=modules/refactoring validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevSecOps, Especialidad Ingeniería, Tecnología SOLID, Senior L2

### Brecha de conocimiento
Conoce, aplica y enseña al equipo de trabajo los conceptos y principios de código limpio y los principios de diseño de software (KISS, SOLID, YAGNI, DRY)

### Reto
- Tema: Practicas de codigo limpio
- Seniority: senior-l2
- Tipo: mixed
- Título: Implementación de principios de código limpio en infraestructura como código
- Tiempo estimado: 10 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Exploración y análisis del código existente — objetivo: Identificar áreas de mejora en el código de infraestructura como código. — entregable (NO resolver): Documento que detalla las áreas de mejora identificadas y las propuestas de mejora.
- Fase 2: Refactorización del código — objetivo: Aplicar los principios de código limpio y los principios de diseño de software en el código de infraestructura como código. — entregable (NO resolver): Código refactorizado que cumple con los principios de código limpio y los principios de diseño de software, junto con la documentación de los cambios y las justificaciones.
- Fase 3: Comunicación y enseñanza al equipo — objetivo: Comunicar y enseñar al equipo los principios de código limpio y los principios de diseño de software aplicados en la refactorización. — entregable (NO resolver): Presentación que comunica y enseña al equipo los principios de código limpio y los principios de diseño de software aplicados en la refactorización, junto con el feedback recopilado.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: modules/analysis/analysis_report.tf ===
# Análisis de código para infraestructura como código
# Identifica violaciones a principios de código limpio y diseño de software

terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

locals {
  clean_code_principles = ["KISS", "SOLID", "YAGNI", "DRY"]

  violation_severity = {
    critical = 3
    high     = 2
    medium   = 1
    low      = 0
  }

  # Función para analizar un módulo
  analyze_module = func(module_path) {
    return []
  }

  # Función para generar resumen
  generate_summary = func(violations) {
    severity_counts = {
      critical = 0
      high     = 0
      medium   = 0
      low      = 0
    }

    severity_counts = {
      critical = length([for v in violations : v if v.severity == "critical"])
      high     = length([for v in violations : v if v.severity == "high"])
      medium   = length([for v in violations : v if v.severity == "medium"])
      low      = length([for v in violations : v if v.severity == "low"])
    }

    score = 100
    score = score - severity_counts.critical * local.violation_severity.critical * 10
    score = score - severity_counts.high * local.violation_severity.high * 5
    score = score - severity_counts.medium * local.violation_severity.medium * 2
    score = score - severity_counts.low * local.violation_severity.low * 1
    score = score < 0 ? 0 : score

    recommendations = concat(
      length([for v in violations : v if v.principle == "KISS"]) > 0 ? ["Simplificar la lógica compleja y dividir en funciones más pequeñas"] : [],
      length([for v in violations : v if v.principle == "SOLID"]) > 0 ? ["Aplicar principios SOLID"] : [],
      length([for v in violations : v if v.principle == "YAGNI"]) > 0 ? ["Eliminar funcionalidades no requeridas actualmente"] : [],
      length([for v in violations : v if v.principle == "DRY"]) > 0 ? ["Extraer código duplicado en funciones o módulos reutilizables"] : []
    )

    return {
      by_severity      = severity_counts
      by_principle     = {}
      score            = score
      recommendations  = recommendations
    }
  }

  # Función para generar reporte
  generate_analysis_report = func(modules) {
    all_violations = flatten([for m in modules : local.analyze_module(m)])

    report = {
      timestamp         = timestamp()
      total_modules     = length(modules)
      total_violations  = length(all_violations)
      violations        = all_violations
      summary           = local.generate_summary(all_violations)
    }

    return jsonencode(report)
  }
}

# TODO(reto): implementa este recurso
# resource "local_file" "analysis_output" {
# }

# TODO(reto): implementa este recurso
# resource "null_resource" "analysis_execution" {
# }

# Recurso principal de análisis
# TODO(reto): implementa este bloque
# resource "null_resource" "analysis_execution" {
# }

# Recurso para salida del análisis
# TODO(reto): implementa este bloque
# resource "local_file" "analysis_output" {
# }

// === ARCHIVO: modules/refactoring/refactoring_service.tf ===
# Servicio de refactorización de código
# Aplica principios de código limpio y diseño de software

terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

locals {
  refactoring_strategies = {
    kiss  = "Simplificar lógica compleja"
    solid = "Aplicar principios SOLID"
    yagni = "Eliminar código no necesario"
    dry   = "Eliminar duplicación"
  }

  refactoring_status = {
    pending     = "pending"
    in_progress = "in_progress"
    completed   = "completed"
    failed      = "failed"
  }

  # Función auxiliar para aplicar estrategia KISS
  apply_kiss = func(target_path) {
    return []
  }

  # Función auxiliar para aplicar estrategia SOLID
  apply_solid = func(target_path) {
    return []
  }

  # Función auxiliar para aplicar estrategia YAGNI
  apply_yagni = func(target_path) {
    return []
  }

  # Función auxiliar para aplicar estrategia DRY
  apply_dry = func(target_path) {
    return []
  }

  # Función para ejecutar refactorización
  execute_refactoring = func(target_path, strategy) {
    start_time = timestamp()

    changes = concat(
      strategy == "kiss" || strategy == "all" ? local.apply_kiss(target_path) : [],
      strategy == "solid" || strategy == "all" ? local.apply_solid(target_path) : [],
      strategy == "yagni" || strategy == "all" ? local.apply_yagni(target_path) : [],
      strategy == "dry" || strategy == "all" ? local.apply_dry(target_path) : []
    )

    return {
      status      = local.refactoring_status["completed"]
      target_path = target_path
      strategy    = strategy
      start_time  = start_time
      end_time    = timestamp()
      changes     = [for c in changes : c]
      errors      = []
    }
  }

  # Función para manejar errores de refactorización
  handle_refactoring_errors = func(errors) {
    critical_patterns = ["error", "fail", "exception", "crash"]

    return {
      total_errors = length(errors)
      critical     = [for e in errors : e if length([for p in critical_patterns : p if contains(lower(e), p)]) > 0]
      warnings     = [for e in errors : e if length([for p in critical_patterns : p if contains(lower(e), p)]) == 0]
      suggestions = length(errors) > 0 ? [
        "Revisar los errores críticos antes de aplicar cambios",
        "Realizar pruebas después de cada refactorización",
        "Mantener el control de versiones actualizado"
      ] : []
    }
  }

  # Función para verificar si un error es crítico
  is_critical = func(error) {
    critical_patterns = ["error", "fail", "exception", "crash"]
    return length([for p in critical_patterns : p if contains(lower(error), p)]) > 0
  }

  # Función para generar sugerencias
  generate_suggestions = func(error_report) {
    return length(error_report["total_errors"]) > 0 ? [
      "Revisar los errores críticos antes de aplicar cambios",
      "Realizar pruebas después de cada refactorización",
      "Mantener el control de versiones actualizado"
    ] : []
  }
}

# TODO(reto): implementa este recurso
# resource "null_resource" "refactoring_execution" {
# }

# TODO(reto): implementa este recurso
# resource "local_file" "refactoring_log" {
# }

# Recurso principal de refactorización
# TODO(reto): implementa este bloque
# resource "null_resource" "refactoring_service" {
# }

# Recurso para logs de refactorización
# TODO(reto): implementa este bloque
# resource "local_file" "refactoring_log" {
# }

// === ARCHIVO: modules/error_handling/error_mapper.tf ===
# Mapeador de errores para infraestructura como código
# Mejora la legibilidad y mantenibilidad del manejo de errores

terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

locals {
  error_categories = {
    validation    = "Error de validación"
    syntax        = "Error de sintaxis"
    permission    = "Error de permisos"
    resource      = "Error de recurso"
    network       = "Error de red"
    configuration = "Error de configuración"
    unknown       = "Error desconocido"
  }

  error_levels = {
    critical = 0
    high     = 1
    medium   = 2
    low      = 3
  }

  # Función para categorizar un error
  categorize_error = func(error_log) {
    error_lower = lower(error_log)

    if contains(error_lower, "validation") || contains(error_lower, "validar") {
      return local.error_categories.validation
    }

    if contains(error_lower, "syntax") || contains(error_lower, "sintaxis") || contains(error_lower, "parse") {
      return local.error_categories.syntax
    }

    if contains(error_lower, "permission") || contains(error_lower, "permiso") || contains(error_lower, "access") {
      return local.error_categories.permission
    }

    if contains(error_lower, "resource") || contains(error_lower, "recurso") {
      return local.error_categories.resource
    }

    if contains(error_lower, "network") || contains(error_lower, "conexión") || contains(error_lower, "timeout") {
      return local.error_categories.network
    }

    if contains(error_lower, "config") || contains(error_lower, "configuración") {
      return local.error_categories.configuration
    }

    return local.error_categories.unknown
  }

  # Función para determinar severidad
  determine_severity = func(error_log) {
    error_lower = lower(error_log)

    critical_keywords = ["fatal", "critical", "crash", "panic"]
    high_keywords     = ["error", "fail", "failed", "exception"]
    medium_keywords   = ["warn", "warning", "advertencia"]
    low_keywords      = ["info", "notice", "debug"]

    if length([for k in critical_keywords : k if contains(error_lower, k)]) > 0 {
      return "critical"
    }

    if length([for k in high_keywords : k if contains(error_lower, k)]) > 0 {
      return "high"
    }

    if length([for k in medium_keywords : k if contains(error_lower, k)]) > 0 {
      return "medium"
    }

    return "low"
  }

  # Función para extraer mensaje
  extract_message = func(error_log) {
    parts = split(":", error_log)
    return length(parts) > 1 ? join(":", slice(parts, 1, length(parts))) : error_log
  }

  # Función para extraer ubicación
  extract_location = func(error_log) {
    return {
      file   = "unknown"
      line   = "0"
      column = "0"
    }
  }

  # Función para mapear un solo error
  map_single_error = func(error_log) {
    category  = local.categorize_error(error_log)
    severity  = local.determine_severity(error_log)
    message   = local.extract_message(error_log)
    location  = local.extract_location(error_log)
    suggestion = local.get_suggestion(category, severity)

    return {
      original    = error_log
      category    = category
      severity    = severity
      message     = message
      location    = location
      suggestion  = suggestion
      mapped_at   = timestamp()
    }
  }

  # Función para mapear múltiples errores
  map_errors = func(error_logs) {
    mapped_errors = [for el in error_logs : local.map_single_error(el)]

    category_counts = {}
    severity_counts = {
      critical = 0
      high     = 0
      medium   = 0
      low      = 0
    }

    for _, err in mapped_errors : {
      category = err.category
      severity = err.severity

      category_counts = merge(category_counts, {
        (category) = lookup(category_counts, category, 0) + 1
      })

      severity_counts = merge(severity_counts, {
        (severity) = lookup(severity_counts, severity, 0) + 1
      })
    }

    critical_count = lookup(severity_counts, "critical", 0)
    high_count     = lookup(severity_counts, "high", 0)

    recommendations = concat(
      critical_count > 0 ? ["Revisar inmediatamente los errores críticos"] : [],
      high_count > 0 ? ["Corregir errores de alta prioridad en el próximo sprint"] : [],
      ["Implementar validación en puntos de entrada", "Agregar logs estructurados para mejor trazabilidad"]
    )

    result = {
      total_errors    = length(error_logs)
      mapped_errors   = mapped_errors
      summary         = {
        by_category = category_counts
        by_severity = severity_counts
      }
      recommendations = recommendations
    }

    return jsonencode(result)
  }

  # Función para obtener sugerencia
  get_suggestion = func(category, severity) {
    suggestions = {
      validation    = "Revisar los valores de entrada y agregar validación adicional"
      syntax        = "Corregir la sintaxis del código o configuración"
      permission    = "Verificar los permisos del recurso o usuario"
      resource      = "Revisar la disponibilidad y configuración del recurso"
      network       = "Verificar la conectividad y configuración de red"
      configuration = "Revisar la configuración del sistema o servicio"
      unknown       = "Investigar el origen del error y documentar la solución"
    }

    return lookup(suggestions, category, suggestions.unknown)
  }
}

# TODO(reto): implementa este recurso
# resource "local_file" "error_map_output" {
# }

# TODO(reto): implementa este recurso
# resource "null_resource" "error_mapping_execution" {
# }

# Recurso principal de mapeo de errores
# TODO(reto): implementa este bloque
# resource "null_resource" "error_mapping_execution" {
# }

# Recurso para salida del mapeo de errores
# TODO(reto): implementa este bloque
# resource "local_file" "error_map_output" {
# }

// === ARCHIVO: modules/documentation/documentation_generator.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

locals {
  documentation_sections = {
    introduction      = "Documentación de Código Refactorizado"
    principles        = "Principios de Código Limpio Aplicados"
    changes_summary   = "Resumen de Cambios Realizados"
    justifications    = "Justificaciones de los Cambios"
    recommendations   = "Recomendaciones Futuras"
  }

  documentation_format = {
    markdown = ".md"
    html     = ".html"
    json     = ".json"
  }

  clean_code_principles_documented = [
    "KISS - Keep It Simple, Stupid",
    "SOLID - Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion",
    "YAGNI - You Aren't Gonna Need It",
    "DRY - Don't Repeat Yourself"
  ]
}

# TODO(reto): implementa este bloque
# resource "null_resource" "documentation_generation" {
# }

# TODO(reto): implementa este bloque
# resource "local_file" "documentation_output" {
# }

output "documentation_output_path" {
  description = "Ruta del archivo de documentación generado"
  value       = null
}

output "documentation_content" {
  description = "Contenido de la documentación generada"
  value       = null
}

output "documentation_sections" {
  description = "Secciones incluidas en la documentación"
  value       = local.documentation_sections
}

output "principles_documented" {
  description = "Principios de código limpio documentados"
  value       = local.clean_code_principles_documented
}

// === ARCHIVO: modules/presentation/presentation_service.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"
}

locals {
  presentation_structure = {
    title       = "Principios de Código Limpio en Infraestructura como Código"
    slides = [
      {
        title  = "Introducción"
        content = "Presentación de los principios de código limpio aplicados a infraestructura como código"
      },
      {
        title  = "KISS - Keep It Simple, Stupid"
        content = "Mantenemos la simplicidad en el código de Terraform"
      },
      {
        title  = "SOLID en Infraestructura"
        content = "Aplicamos los principios SOLID en el diseño de módulos"
      },
      {
        title  = "YAGNI - You Aren't Gonna Need It"
        content = "Implementamos solo lo necesario"
      },
      {
        title  = "DRY - Don't Repeat Yourself"
        content = "Evitamos la duplicación mediante módulos reutilizables"
      },
      {
        title  = "Resultados Obtenidos"
        content = "Mejoras en mantenibilidad y legibilidad del código"
      },
      {
        title  = "Preguntas y Discusión"
        content = "Espacio para preguntas y feedback del equipo"
      }
    ]
  }

  presentation_format = {
    slides_per_section = 1
    duration_minutes   = 30
    audience_level     = "intermediate"
  }
}

# TODO(reto): implementa este bloque
# resource "null_resource" "presentation_preparation" {
# }

# TODO(reto): implementa este bloque
# resource "local_file" "presentation_output" {
# }

output "presentation_output_path" {
  description = "Ruta del archivo de presentación generado"
  value       = null
}

output "presentation_content" {
  description = "Contenido de la presentación"
  value       = null
}

output "presentation_title" {
  description = "Título de la presentación"
  value       = local.presentation_structure.title
}

output "presentation_slides_count" {
  description = "Número de slides en la presentación"
  value       = length(local.presentation_structure.slides)
}

output "presentation_metadata" {
  description = "Metadatos de la presentación"
  value       = local.presentation_format
}

// === ARCHIVO: modules/analysis/variables.tf ===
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

// === ARCHIVO: modules/analysis/outputs.tf ===
output "analysis_report_path" {
  description = "Ruta del informe de análisis generado"
  value       = var.output_path
}

output "analysis_timestamp" {
  description = "Marca de tiempo del análisis"
  value       = timestamp()
}

// === ARCHIVO: tests/acceptance/f1.tftest.hcl ===
mock_provider "aws" {}

mock_provider "null" {}

mock_provider "local" {}

run "test_analysis_report_generation" {
  command = plan

  assert {
    condition     = length(module.analysis.analysis_report_path) > 0
    error_message = "El informe de análisis debe generarse correctamente"
  }
}

run "test_analysis_with_multiple_modules" {
  command = plan

  variables {
    target_modules = [
      "modules/refactoring",
      "modules/error_handling",
      "modules/documentation"
    ]
  }

  assert {
    condition     = length(var.target_modules) >= 3
    error_message = "Debe analizar múltiples módulos"
  }
}

run "test_analysis_output_format" {
  command = plan

  variables {
    output_path = "reports/custom_analysis.json"
  }

  assert {
    condition     = var.output_path == "reports/custom_analysis.json"
    error_message = "El formato de salida debe ser configurable"
  }
}

run "test_analysis_severity_filter" {
  command = plan

  variables {
    min_severity = "high"
  }

  assert {
    condition     = var.min_severity == "high"
    error_message = "El filtro de severidad debe funcionar correctamente"
  }
}

run "test_analysis_recommendations_enabled" {
  command = plan

  variables {
    include_recommendations = true
  }

  assert {
    condition     = var.include_recommendations == true
    error_message = "Las recomendaciones deben estar habilitadas"
  }
}

// === ARCHIVO: modules/refactoring/variables.tf ===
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

// === ARCHIVO: modules/refactoring/outputs.tf ===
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

// === ARCHIVO: modules/error_handling/variables.tf ===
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

// === ARCHIVO: modules/error_handling/outputs.tf ===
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

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
mock_provider "aws" {}
mock_provider "null" {}
mock_provider "local" {}

run "test_refactoring_service_clean_code_principles" {
  command = plan

  assert {
    condition     = length(module.refactoring_service) > 0
    error_message = "RefactoringService debe estar disponible"
  }
}

run "test_refactoring_service_apply_principles" {
  command = plan

  assert {
    condition     = can(module.refactoring_service.output.refactoring_status)
    error_message = "RefactoringService debe aplicar principios de código limpio"
  }
}

run "test_error_mapper_map_errors" {
  command = plan

  assert {
    condition     = length(module.error_handling) > 0
    error_message = "ErrorMapper debe estar disponible"
  }
}

run "test_error_mapper_error_handling" {
  command = plan

  assert {
    condition     = can(module.error_handling.output.error_map_path)
    error_message = "ErrorMapper debe mapear errores correctamente"
  }
}

run "test_documentation_generator_generate" {
  command = plan

  assert {
    condition     = length(module.documentation) > 0
    error_message = "DocumentationGenerator debe estar disponible"
  }
}

run "test_documentation_generator_output" {
  command = plan

  assert {
    condition     = can(module.documentation.output.documentation_output_path)
    error_message = "DocumentationGenerator debe generar documentación"
  }
}

run "test_documentation_generator_principles" {
  command = plan

  assert {
    condition     = can(module.documentation.output.principles_documented)
    error_message = "DocumentationGenerator debe documentar los principios aplicados"
  }
}

run "test_refactoring_error_handling" {
  command = plan

  assert {
    condition     = can(module.refactoring_service.output.changes_applied)
    error_message = "RefactoringService debe manejar errores adecuadamente"
  }
}

run "test_error_mapper_categories" {
  command = plan

  assert {
    condition     = can(module.error_handling.output.error_categories)
    error_message = "ErrorMapper debe categorizar errores"
  }
}

run "test_integration_refactoring_to_documentation" {
  command = plan

  assert {
    condition     = can(module.documentation.output.documentation_content)
    error_message = "La documentación debe generarse a partir del código refactorizado"
  }
}

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
mock_provider "aws" {}
mock_provider "null" {}
mock_provider "local" {}

run "test_presentation_service_prepare" {
  command = plan

  assert {
    condition     = length(module.presentation) > 0
    error_message = "PresentationService debe estar disponible"
  }
}

run "test_presentation_service_output" {
  command = plan

  assert {
    condition     = can(module.presentation.output.presentation_output_path)
    error_message = "PresentationService debe generar la presentación"
  }
}

run "test_presentation_service_title" {
  command = plan

  assert {
    condition     = can(module.presentation.output.presentation_title)
    error_message = "PresentationService debe tener un título"
  }
}

run "test_presentation_service_slides" {
  command = plan

  assert {
    condition     = module.presentation.output.presentation_slides_count > 0
    error_message = "PresentationService debe tener slides"
  }
}

run "test_presentation_service_content" {
  command = plan

  assert {
    condition     = can(module.presentation.output.presentation_content)
    error_message = "PresentationService debe tener contenido"
  }
}

run "test_presentation_service_clean_code_principles" {
  command = plan

  assert {
    condition     = can(regex("KISS", module.presentation.output.presentation_content))
    error_message = "PresentationService debe incluir principios KISS"
  }
}

run "test_presentation_service_solid_principles" {
  command = plan

  assert {
    condition     = can(regex("SOLID", module.presentation.output.presentation_content))
    error_message = "PresentationService debe incluir principios SOLID"
  }
}

run "test_presentation_service_yagni_principles" {
  command = plan

  assert {
    condition     = can(regex("YAGNI", module.presentation.output.presentation_content))
    error_message = "PresentationService debe incluir principios YAGNI"
  }
}

run "test_presentation_service_dry_principles" {
  command = plan

  assert {
    condition     = can(regex("DRY", module.presentation.output.presentation_content))
    error_message = "PresentationService debe incluir principios DRY"
  }
}

run "test_presentation_service_team_communication" {
  command = plan

  assert {
    condition     = can(regex("equipo", module.presentation.output.presentation_content))
    error_message = "PresentationService debe comunicar al equipo los principios"
  }
}

// === ARCHIVO: environments/dev/terraform.tfvars ===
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

// === ARCHIVO: environments/prod/terraform.tfvars ===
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

// === ARCHIVO: main.tf ===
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

// === ARCHIVO: variables.tf ===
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
```
