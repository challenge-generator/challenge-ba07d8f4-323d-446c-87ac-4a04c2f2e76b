# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Implementación de principios de código limpio en infraestructura como código**.

| | |
|---|---|
| Tema | Practicas de codigo limpio |
| Nivel | senior-l2 |
| Chapter | DevSecOps |
| Especialidad | DevSecOps |
| Stack | HCL / Terraform |
| Patron arquitectonico | modular con capas por ambiente y módulos reutilizables |
| Tiempo estimado | 10 horas |

## Herramientas

- **SOLID**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **KISS**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **DRY**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **YAGNI**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.

## Receta del stack

Esqueleto obligatorio:

- `azure-pipelines.yml o .github/workflows/*.yml con stages reales`
- `Dockerfile multi-stage`
- `.dockerignore`
- `main.tf, variables.tf y outputs.tf de Terraform en la raiz del proyecto`
- `environments/{env}/terraform.tfvars`
- `scripts/ con los scripts de build y healthcheck`
- `sonar-project.properties`

Trampas conocidas:

- `required_version` de Terraform va como RANGO (`>= 1.5`), nunca exacto: pineado, el proyecto no corre con otra version instalada.
- Los providers tambien con restriccion flexible (`~> 5.0`).
- El Dockerfile multi-stage necesita que la etapa final copie el artefacto de la etapa de build, no el codigo fuente.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `terraform init -backend=false && terraform -chdir=modules/analysis init -backend=false && terraform -chdir=modules/documentation init -backend=false && terraform -chdir=modules/error_handling init -backend=false && terraform -chdir=modules/presentation init -backend=false && terraform -chdir=modules/refactoring init -backend=false && terraform validate && terraform -chdir=modules/analysis validate && terraform -chdir=modules/documentation validate && terraform -chdir=modules/error_handling validate && terraform -chdir=modules/presentation validate && terraform -chdir=modules/refactoring validate` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `terraform init -backend=false && terraform -chdir=modules/analysis init -backend=false && terraform -chdir=modules/documentation init -backend=false && terraform -chdir=modules/error_handling init -backend=false && terraform -chdir=modules/presentation init -backend=false && terraform -chdir=modules/refactoring init -backend=false && terraform validate && terraform -chdir=modules/analysis validate && terraform -chdir=modules/documentation validate && terraform -chdir=modules/error_handling validate && terraform -chdir=modules/presentation validate && terraform -chdir=modules/refactoring validate` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Exploración y análisis del código existente**: Documento que detalla las áreas de mejora identificadas y las propuestas de mejora.
- **Fase 2 — Refactorización del código**: Código refactorizado que cumple con los principios de código limpio y los principios de diseño de software, junto con la documentación de los cambios y las justificaciones.
- **Fase 3 — Comunicación y enseñanza al equipo**: Presentación que comunica y enseña al equipo los principios de código limpio y los principios de diseño de software aplicados en la refactorización, junto con el feedback recopilado.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `modules/analysis/analysis_report.tf` — La pieza p1 (Análisis de código, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/refactoring/refactoring_service.tf` — La pieza p2 (Refactorización de código, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/error_handling/error_mapper.tf` — La pieza p3 (Mapeo de errores, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/documentation/documentation_generator.tf` — La pieza p4 (Generación de documentación, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/presentation/presentation_service.tf` — La pieza p5 (Preparación de presentación, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Exploración y análisis del código existente | Análisis de código | — | El documento detalla las áreas de mejora identificadas y las propuestas de mejora. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Refactorización del código | Refactorización de código | — | El código refactorizado cumple con los principios de código limpio y los principios de diseño de software.; La documentación detalla los cambios realizados y las justificaciones. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Refactorización del código | Mapeo de errores | — | El código refactorizado cumple con los principios de código limpio y los principios de diseño de software.; La documentación detalla los cambios realizados y las justificaciones. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Refactorización del código | Generación de documentación | — | El código refactorizado cumple con los principios de código limpio y los principios de diseño de software.; La documentación detalla los cambios realizados y las justificaciones. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Comunicación y enseñanza al equipo | Preparación de presentación | — | La presentación comunica y enseña al equipo los principios de código limpio y los principios de diseño de software aplicados en la refactorización.; El feedback del equipo ha sido recopilado. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Restricciones del pedido

| Restriccion | Donde se cumple | Estado |
|-------------|-----------------|--------|
| Aplicar los principios de código limpio y los principios de diseño de software en el código de infraestructura como código. | sin ubicar | Restriccion no verificada en sin ubicar |

## Lo que falta y tenes que completar

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### Presentes (20)

- `versions.tf`
- `providers.tf`
- `modules/analysis/analysis_report.tf`
- `modules/refactoring/refactoring_service.tf`
- `modules/error_handling/error_mapper.tf`
- `modules/documentation/documentation_generator.tf`
- `modules/presentation/presentation_service.tf`
- `modules/analysis/variables.tf`
- `modules/analysis/outputs.tf`
- `tests/acceptance/f1.tftest.hcl`
- `modules/refactoring/variables.tf`
- `modules/refactoring/outputs.tf`
- `modules/error_handling/variables.tf`
- `modules/error_handling/outputs.tf`
- `tests/acceptance/f2.tftest.hcl`
- `tests/acceptance/f3.tftest.hcl`
- `environments/dev/terraform.tfvars`
- `environments/prod/terraform.tfvars`
- `main.tf`
- `variables.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `modules/analysis` (presente)
- `modules/refactoring` (presente)
- `modules/error_handling` (presente)
- `modules/documentation` (presente)
- `modules/presentation` (presente)
- `environments/dev` (presente)
- `environments/prod` (presente)
- `scripts` (ausente)

## Verificacion

```bash
terraform init -backend=false && terraform -chdir=modules/analysis init -backend=false && terraform -chdir=modules/documentation init -backend=false && terraform -chdir=modules/error_handling init -backend=false && terraform -chdir=modules/presentation init -backend=false && terraform -chdir=modules/refactoring init -backend=false && terraform validate && terraform -chdir=modules/analysis validate && terraform -chdir=modules/documentation validate && terraform -chdir=modules/error_handling validate && terraform -chdir=modules/presentation validate && terraform -chdir=modules/refactoring validate
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **modular con capas por ambiente y módulos reutilizables**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter DevSecOps, Especialidad Ingeniería, Tecnología SOLID, Senior L2
- Brecha que el reto ataca: Conoce, aplica y enseña al equipo de trabajo los conceptos y principios de código limpio y los principios de diseño de software (KISS, SOLID, YAGNI, DRY)

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
