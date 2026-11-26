# Implementación de principios de código limpio en infraestructura como código

El equipo de desarrollo necesita mejorar la calidad y mantenibilidad del código de infraestructura como código. El objetivo es aplicar los principios de código limpio y los principios de diseño de software (KISS, SOLID, YAGNI, DRY) para garantizar que el código sea legible, escalable y fácil de mantener.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Practicas de codigo limpio |
| **Nivel** | senior-l2 |
| **Tipo** | mixed |
| **Tiempo estimado** | 10 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** Terraform
- **Version:** 1.5+

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y verificar que compila y arranca antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y compila ejecutando `terraform init -backend=false && terraform -chdir=modules/analysis init -backend=false && terraform -chdir=modules/documentation init -backend=false && terraform -chdir=modules/error_handling init -backend=false && terraform -chdir=modules/presentation init -backend=false && terraform -chdir=modules/refactoring init -backend=false && terraform validate && terraform -chdir=modules/analysis validate && terraform -chdir=modules/documentation validate && terraform -chdir=modules/error_handling validate && terraform -chdir=modules/presentation validate && terraform -chdir=modules/refactoring validate` en la raíz del repositorio.
- Confirma que el comando termina sin errores: el proyecto arranca y sus pruebas corren.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** El proyecto compila/arranca sin errores con `terraform init -backend=false && terraform -chdir=modules/analysis init -backend=false && terraform -chdir=modules/documentation init -backend=false && terraform -chdir=modules/error_handling init -backend=false && terraform -chdir=modules/presentation init -backend=false && terraform -chdir=modules/refactoring init -backend=false && terraform validate && terraform -chdir=modules/analysis validate && terraform -chdir=modules/documentation validate && terraform -chdir=modules/error_handling validate && terraform -chdir=modules/presentation validate && terraform -chdir=modules/refactoring validate`.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Exploración y análisis del código existente

**Objetivo:** Identificar áreas de mejora en el código de infraestructura como código.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Analizar el código de infraestructura como código existente.
- Identificar áreas de mejora en el código.
- Documentar las áreas de mejora identificadas y las propuestas de mejora.

**Entregable:** Documento que detalla las áreas de mejora identificadas y las propuestas de mejora.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa los principios de código limpio y los principios de diseño de software.
- Considera cómo estos principios se aplican a la infraestructura como código.

</details>

### Fase 2: Refactorización del código

**Objetivo:** Aplicar los principios de código limpio y los principios de diseño de software en el código de infraestructura como código.

**Tiempo estimado:** 5 horas

**Instrucciones:**

- Refactorizar el código de infraestructura como código aplicando los principios de código limpio y los principios de diseño de software.
- Documentar los cambios realizados y las justificaciones.

**Entregable:** Código refactorizado que cumple con los principios de código limpio y los principios de diseño de software, junto con la documentación de los cambios y las justificaciones.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa los detalles de cada principio y cómo se aplican en la práctica.
- Considera cómo tus cambios impactan en la legibilidad, escalabilidad y mantenibilidad del código.

</details>

### Fase 3: Comunicación y enseñanza al equipo

**Objetivo:** Comunicar y enseñar al equipo los principios de código limpio y los principios de diseño de software aplicados en la refactorización.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Preparar una presentación que comunique y enseñe al equipo los principios de código limpio y los principios de diseño de software aplicados en la refactorización.
- Recopilar el feedback del equipo.

**Entregable:** Presentación que comunica y enseña al equipo los principios de código limpio y los principios de diseño de software aplicados en la refactorización, junto con el feedback recopilado.

<details>
<summary>Pistas de conocimiento</summary>

- Considera cómo presentar los principios de manera clara y concisa.
- Piensa en ejemplos prácticos que ilustren la aplicación de estos principios.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué son los principios de código limpio y los principios de diseño de software?
- **paraQueSirve**: ¿Para qué sirven los principios de código limpio y los principios de diseño de software en la infraestructura como código?
- **comoSeUsa**: ¿Cómo se aplican los principios de código limpio y los principios de diseño de software en la refactorización del código de infraestructura como código?
- **erroresComunes**: ¿Cuáles son los errores comunes al aplicar los principios de código limpio y los principios de diseño de software?
- **queDecisionesImplica**: ¿Qué decisiones implica aplicar los principios de código limpio y los principios de diseño de software en la infraestructura como código?

## Criterios de Evaluacion

- Identificación de áreas de mejora en el código de infraestructura como código.
- Aplicación de los principios de código limpio y los principios de diseño de software en la refactorización del código.
- Comunicación y enseñanza efectiva al equipo de los principios aplicados.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Exploración y análisis del código existente | Análisis de código | — | El documento detalla las áreas de mejora identificadas y las propuestas de mejora. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Refactorización del código | Refactorización de código | — | El código refactorizado cumple con los principios de código limpio y los principios de diseño de software.; La documentación detalla los cambios realizados y las justificaciones. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Refactorización del código | Mapeo de errores | — | El código refactorizado cumple con los principios de código limpio y los principios de diseño de software.; La documentación detalla los cambios realizados y las justificaciones. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Refactorización del código | Generación de documentación | — | El código refactorizado cumple con los principios de código limpio y los principios de diseño de software.; La documentación detalla los cambios realizados y las justificaciones. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Comunicación y enseñanza al equipo | Preparación de presentación | — | La presentación comunica y enseña al equipo los principios de código limpio y los principios de diseño de software aplicados en la refactorización.; El feedback del equipo ha sido recopilado. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Restricciones del pedido

| Restriccion | Donde se cumple | Estado |
|-------------|-----------------|--------|
| Aplicar los principios de código limpio y los principios de diseño de software en el código de infraestructura como código. | sin ubicar | Restriccion no verificada en sin ubicar |

## Herramientas

- **SOLID**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **KISS**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **DRY**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **YAGNI**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
terraform init -backend=false && terraform -chdir=modules/analysis init -backend=false && terraform -chdir=modules/documentation init -backend=false && terraform -chdir=modules/error_handling init -backend=false && terraform -chdir=modules/presentation init -backend=false && terraform -chdir=modules/refactoring init -backend=false && terraform validate && terraform -chdir=modules/analysis validate && terraform -chdir=modules/documentation validate && terraform -chdir=modules/error_handling validate && terraform -chdir=modules/presentation validate && terraform -chdir=modules/refactoring validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
