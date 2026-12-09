---
title: "Reglas técnicas: prompts y CoT para acelerar el contexto de los LLM"
description: "Estándares, filosofía y cadenas de razonamiento (CoT) que guían el trabajo técnico de Rodrigo Álvarez (@incognia). Incluye reglas lingüísticas, de licenciamiento, estilo y flujos DevOps."
---

# Reglas técnicas: prompts y CoT para acelerar el contexto de los LLM

*Última modificación: 8 de diciembre de 2026, 22:05 (CST)*

[![CI](https://github.com/incognia/rules/actions/workflows/ci.yaml/badge.svg)](https://github.com/incognia/rules/actions/workflows/ci.yaml)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0.html)
[![Markdown](https://img.shields.io/badge/Made%20with-Markdown-1f425f.svg)](https://commonmark.org)
[![Spanish](https://img.shields.io/badge/Language-Spanish%20(MX)-green.svg)](https://es.wikipedia.org/wiki/Espa%C3%B1ol_mexicano)
[![CoTs](https://img.shields.io/badge/CoTs-24-blue.svg)](./cot/)
[![Skills](https://img.shields.io/badge/Skills-19-green.svg)](./.agents/skills/)
[![Rulesets](https://img.shields.io/badge/Rulesets-20-orange.svg)](./rulesets/)

## Definiciones rápidas

- *Prompt*: instrucción o contexto que le das al modelo para indicarle qué hacer, con qué tono y bajo qué restricciones.
- CoT (*Chain-of-Thought*): cadena de razonamiento paso a paso que hace explícito cómo se llega a una respuesta, útil para tareas complejas.

Este repositorio contiene las reglas, estándares y filosofía que guían el trabajo técnico y la colaboración en los proyectos de Rodrigo Álvarez. En la práctica diaria se prioriza el uso de los CoT: los documentos describen la lógica de las reglas, pero las herramientas de trabajo cotidianas son los CoT en sí.

## Filosofía principal

Un manifiesto contra tres males endémicos en tecnología latinoamericana:

- **Mercenazgo:** trabajos mediocres sin compromiso real
- **Egoísmo técnico:** acaparar conocimiento para crear dependencia
- **Falta de identidad:** complejos culturales que degradan la calidad

### Contexto académico relacionado

- La idea de usar este repositorio como contexto instruccional para LLM se alinea con la línea de investigación «chain-of-thought prompting», que muestra que proporcionar cadenas de razonamiento mejora el desempeño en tareas complejas.
- Referencia: Jason Wei et al., «Chain-of-Thought Prompting Elicits Reasoning in Large Language Models», arXiv:2201.11903. DOI: [10.48550/arXiv.2201.11903](https://doi.org/10.48550/arXiv.2201.11903) (resumen: [arXiv:2201.11903](https://arxiv.org/abs/2201.11903)).

## Flujo de trabajo diario con CoT (recomendado)

Principio operativo: los documentos de `rulesets/` contienen la lógica y las reglas; sin embargo, las herramientas de trabajo del día a día son los CoT ubicados en `cot/`.

### Configuración inicial (una sola vez)

#### Instalar o actualizar (macOS, Linux y Windows con WSL)

```bash
# 1. Clonar el repositorio (en WSL, dentro de WSL) o actualizarlo si ya existe
git clone git@github.com:incognia/rules.git ~/rules 2>/dev/null || git -C ~/rules pull

# 2. Instalar skills y workflows globales (detecta la plataforma automáticamente)
~/rules/scripts/sync_global.sh

# 3. (Opcional, para contribuir) activar los hooks de commit del repositorio
npm --prefix ~/rules run hooks:install
```

`sync_global.sh` siempre se ejecuta desde un clon local: no se admite ejecutarlo con `curl … | bash`, para que puedas revisar lo que corre antes de ejecutarlo.

**Notas**:

- `sync_global.sh` detecta la plataforma (macOS, Linux, Windows o WSL) y copia a las rutas correctas:
  - *Skills* (`SKILL.md`): `~/.agents/skills/` (en WSL, la carpeta de usuario de Windows); se reflejan completas, así que los archivos borrados dentro de una *skill* también se eliminan, y se quitan las *skills* que el *script* instaló antes y ya no existen en el repositorio. Las reconocen Warp, Cursor, Gemini y otros; GitHub Copilot CLI y Codex las descubren directo en esta carpeta, sin copia ni enlace adicional
  - *Skills* para Antigravity CLI (`agy`): no lee `~/.agents/skills/`, así que, si está instalado (`~/.gemini/antigravity-cli/`), cada *skill* se enlaza como carpeta en `~/.gemini/antigravity-cli/skills/<nombre>/`; nunca sobrescribe una ajena y limpia los enlaces colgantes
  - *Skills* para Claude Code: cada `SKILL.md` instalado se enlaza a `~/.claude/commands/<nombre>.md` para que Claude Code reconozca `/nombre` (sin este enlace, Claude Code ignora los *slash commands*); solo enlaza las *skills* de este repositorio, nunca sobrescribe un comando ajeno y limpia los enlaces colgantes
  - *Workflows* (`*.yaml`) en macOS: `~/.warp/workflows/`
  - *Workflows* en Linux: `$XDG_DATA_HOME/warp-terminal/workflows/`
  - *Workflows* en Windows: `$APPDATA\warp\Warp\data\workflows\`; en WSL no hay una ruta conocida de Warp y se usa `~/.warp/workflows/`
  - Los *workflows* que el *script* instaló antes y ya no existen en el repositorio se eliminan
- `cot/`, `rulesets/` y `templates/` se copian a `~/rules/` solo si el repositorio está clonado en otra ruta; si el clon ya vive en `~/rules/`, no se copia nada
- `scripts/atlassian/` y el `.env` local (credenciales Atlassian, permisos 600) también se copian a `~/rules/` en ese caso; el resto de `scripts/` no se copia y se ejecuta directo desde el repositorio
- El `.env` nunca se versiona: se crea a partir de `.env.example` y guarda credenciales y datos sensibles (sitios de Atlassian, identificadores de la aplicación de Graph, la instancia de HedgeDoc, IP e infraestructura de los ambientes, datos de contacto). `sync_global.sh` lo refleja en la sección `RULES_ENV` de `~/.secrets.yaml`. El repositorio es público, así que los archivos versionados solo llevan marcadores como `<client_ip>` o `{GATEWAY_IP}`
- Para actualizar después de un `git pull`, solo ejecuta: `~/rules/scripts/sync_global.sh`
- `cot/`, `rulesets/` y `templates/` se acceden por ruta canónica, sin enlace simbólico (`~/rules/cot/`, `~/rules/rulesets/`); la excepción es la exportación de *skills* a Claude Code arriba, que sí usa un enlace simbólico

#### Instalar o actualizar (Windows nativo)

```powershell
# 1. Clonar el repositorio (o actualizarlo con: git -C $HOME\rules pull)
git clone git@github.com:incognia/rules.git $HOME\rules

# 2. Instalar skills y workflows globales
pwsh -NoProfile -ExecutionPolicy Bypass -File $HOME\rules\scripts\sync_global.ps1

# 3. Verificar Python (lo usan scripts/commit_trailer.py y scripts/atlassian/)
python3 --version
```

**Notas**:

- En Windows nativo se usa `sync_global.ps1`, no `sync_global.sh`: desde PowerShell, `bash` abre WSL, y en Git Bash los enlaces simbólicos se vuelven copias que no se actualizan. Detalles en [docs/SYNC.md](./docs/SYNC.md)
- **Python se instala desde [python.org](https://www.python.org/downloads/windows/)**, con el *Python install manager* o con el instalador de la versión estable más reciente, y no desde la Microsoft Store ni con winget, que suelen ir atrás de las versiones de seguridad. Por ejemplo, el 7 de noviembre de 2026 winget no tenía la serie 3.15, y su 3.13.17 no traía la corrección de certificados de la 3.13.18. En macOS y Linux se usa el Python del sistema o del gestor de paquetes
- Conviene la instalación por usuario, que es la del *Python install manager*: las instalaciones para todos los usuarios en `C:\Program Files` fueron justo el escenario de la escalada de privilegios CVE-2026-12003 en las versiones vulnerables
- `python3 --version` debe responder con la versión instalada. Si abre la Microsoft Store o dice que no se encontró Python, `python3` sigue apuntando al alias de la Store: se desactiva en Configuración > Aplicaciones > Configuración avanzada de aplicaciones > Alias de ejecución de aplicaciones. El *Python install manager* crea `python`, `python3` y `py`

**Invocación de *skills* por herramienta**: la misma *skill* usa el prefijo de la herramienta que la ejecuta; el nombre y los argumentos no cambian.

| Herramienta | De dónde la lee | Invocar | Con argumentos |
|-------------|-----------------|---------|----------------|
| Claude Code | `~/.claude/commands/<nombre>.md` (enlace de `sync_global.sh`) | `/changelogger` | `/linguistics README.md` |
| GitHub Copilot CLI | `~/.agents/skills/<nombre>/` | `/changelogger` | `/linguistics README.md` |
| Codex | `~/.agents/skills/<nombre>/` (y `.agents/skills/` del repositorio) | `$changelogger` | `$linguistics README.md` |
| Antigravity CLI (`agy`) | `~/.gemini/antigravity-cli/skills/<nombre>/` (enlace de `sync_global.sh`) y `.agents/skills/` del repositorio | `/changelogger` | `/linguistics README.md` |

En este README los ejemplos usan `/nombre`; en Codex cambia el prefijo por `$`. Con `/skills` dentro de Codex ves las que descubrió.

### Uso diario

```mermaid
flowchart LR
    A["Usuario con tarea"] --> B{"¿Qué necesito hacer?"}
    B -->|Commits| C["~/rules/cot/committing.md"]
    B -->|Obtener contexto| D["~/rules/cot/context.md"]
    B -->|Actualizar CHANGELOG| E["~/rules/cot/changelog.md"]
    B -->|Configurar Git| F["~/rules/cot/git_init.md"]
    B -->|Aplicar reglas lingüísticas| G["~/rules/cot/linguistics.md"]
    B -->|Hacer respaldos| H["~/rules/cot/backup.md"]
    B -->|Publicar versión| L["~/rules/cot/release.md"]
    B -->|Evaluar spec para OpenSpec| M["~/rules/cot/sdd_readiness.md"]
    B -->|Revisar un pull request| N["~/rules/cot/pr_check.md"]
    
    C --> I["Ejecución de CoT<br/>en herramienta LLM"]
    D --> I
    E --> I
    F --> I
    G --> I
    H --> I
    L --> I
    M --> I
    N --> I
    
    I --> J["Tarea completada<br/>según protocolo"]
    
    K["Referencia conceptual<br/>~/rules/rulesets/*.md"] -.-> B
    
    style A fill:#f9f,stroke:#333,stroke-width:2px
    style J fill:#9f9,stroke:#333,stroke-width:2px
    style K fill:#bbf,stroke:#333,stroke-width:2px,stroke-dasharray: 5 5
```

**Ejemplos de invocación**:

- `Aplica ~/rules/cot/committing.md`
- `Aplica ~/rules/cot/context.md`
- `Aplica ~/rules/cot/changelog.md`

**Principio clave**: prioriza siempre los CoT para ejecución; usa los documentos de `rulesets/` como referencia conceptual.

## Documentos incluidos

- **[PHILOSOPHY.md](./PHILOSOPHY.md)** - filosofía principal y manifiesto de desarrollo
- **[AGENTS.md](./AGENTS.md)** - guía para agentes IA que trabajan con este repositorio
- **[CORPORATE.md](./rulesets/CORPORATE.md)** - perfil profesional corporativo
- **[TEACHING.md](./rulesets/TEACHING.md)** - perfil educativo y de divulgación científica
- **[ATTRIBUTION.md](./rulesets/ATTRIBUTION.md)** - reglas de atribución personal
- **[COMMITTING.md](./rulesets/COMMITTING.md)** - reglas para mensajes de *commit*, idioma por contexto y gestión de cambios
- **[PR_CHECK.md](./rulesets/PR_CHECK.md)** - puertas de verificación de *pull requests* (formato de *commits*, CHANGELOG y archivos ajenos), con su *script* y su integración en CI
- **[RELEASING.md](./rulesets/RELEASING.md)** - reglas de *tags* semánticos y *releases* en GitHub o GitLab
- **[SDD_READINESS.md](./rulesets/SDD_READINESS.md)** - rúbrica de madurez de especificaciones para OpenSpec, con Platform Readiness
- **[CRITICAL_COT_READING.md](./rulesets/CRITICAL_COT_READING.md)** - regla de lectura completa de los CoT
- **[GIT.md](./rulesets/GIT.md)** - configuración inicial de cuentas GitHub y GitLab
- **[LICENSING.md](./rulesets/LICENSING.md)** - reglas de licenciamiento para proyectos
- **[LINGUISTICS.md](./rulesets/LINGUISTICS.md)** - reglas lingüísticas de español mexicano como referente
- **[STYLING.md](./rulesets/STYLING.md)** - reglas de estilo para documentos Markdown (proyectos laborales)
- **[BACKUPS.md](./rulesets/BACKUPS.md)** - políticas de respaldos y operaciones destructivas
- **[GLOSSARY.md](./rulesets/GLOSSARY.md)** - glosario técnico de términos empleados
- **[MAIL.md](./rulesets/MAIL.md)** - reglas de composición de correos HTML para OWA
- **[BMAIL.md](./rulesets/BMAIL.md)** - reglas de redacción de correo empresarial en inglés
- **[KUBE.md](./rulesets/KUBE.md)** - reglas de análisis de clústeres Kubernetes
- **[KUBETBS.md](./rulesets/KUBETBS.md)** - reglas de *troubleshooting* de microservicios en Kubernetes
- **[LATEX.md](./rulesets/LATEX.md)** - reglas de generación de documentos LaTeX con XeLaTeX
- **[VAULT.md](./rulesets/VAULT.md)** - reglas de operación con HashiCorp Vault CLI
- **[docs/MAIL.md](./docs/MAIL.md)** - envío de correo desde CLI (modos owa, mac, graph y token; configuración de Graph API y ciclo de vida del *token*)
- **[docs/SYNC.md](./docs/SYNC.md)** - mecanismo de sincronización global de `sync_global.sh` y `sync_global.ps1`, y espejo del `.env` en `~/.secrets.yaml`
- **[marketplace/README.md](./marketplace/README.md)** - especificación genérica de un *marketplace* de *plugins* de Claude Code y su kit de arranque (bajo MIT)
- **[SECURITY.md](./SECURITY.md)** - cómo reportar una vulnerabilidad y dónde viven los datos sensibles
- **[NOTICE](./NOTICE)** - qué queda fuera de la GPLv3: marcas, firma y la carpeta `marketplace/` (MIT)
- **[CHANGELOG.md](./CHANGELOG.md)** - historial de cambios del proyecto

## Especialización técnica

Ingeniería DevOps con enfoque en Kubernetes nativo sobre Proxmox VE *bare-metal*, GitOps, observabilidad y mallas de servicios. El perfil técnico completo se mantiene en un solo lugar: [PHILOSOPHY.md](./PHILOSOPHY.md#11-especialización-técnica).

## Flujo de decisión para aplicación de reglas

La mayoría de las reglas en este repositorio tienen una **dualidad de contextos** (personal vs laboral). El flujo de decisión para determinar qué reglas aplicar es el siguiente:

### 1. Identificación del contexto del proyecto

- **Contexto laboral**: proyectos desarrollados para o bajo contrato con **Kabat One**
- **Contexto personal**: proyectos independientes, experimentales o de desarrollo personal

### 2. Aplicación de reglas por contexto

| Aspecto | Personal (`@incognia`) | Laboral (`@incogniadev`) |
|---------|------------------------|---------------------------|
| **Licenciamiento** | GPLv3 (*copyleft*) de forma predeterminada; MIT cuando así lo decido | MIT (permisiva), con el empleador como titular |
| **Autoría** | Rodrigo Álvarez (@incognia) | Rodrigo Álvarez (@incogniadev) |
| **Correo** | [incognia@gmail.com](mailto:incognia@gmail.com) | [ralvarez@kabatone.com](mailto:ralvarez@kabatone.com) |
| **Llave SSH (repositorios)** | ~/.ssh/incognia | ~/.ssh/kone |
| **Llave SSH (servidores)** | ~/.ssh/faraday | ~/.ssh/cad (la mayoría) y ~/.ssh/kone (parte de la infraestructura propia) |
| **Estilo de documentos** | No definido aún | [STYLING.md](./rulesets/STYLING.md) aplicable |
| **Idioma documentación** | Español mexicano | Español mexicano |
| **Idioma de código, comentarios y *commits*** | Inglés internacional (UK) | Inglés internacional (UK) |
| **Idioma CHANGELOG y *releases*** | Idioma principal del repositorio | Idioma principal del repositorio |
| **Idioma en Confluence** | Inglés internacional (UK) | Inglés internacional (UK) |

Esta es la clasificación canónica de los *rulesets*; PHILOSOPHY.md la enlaza en vez de repetirla.

### 3. Reglas universales (aplican a ambos contextos)

- **PHILOSOPHY.md**: principios generales de trabajo
- **LINGUISTICS.md**: español mexicano como estándar cultural
- **COMMITTING.md**: Conventional *Commits* en inglés internacional (UK) e idioma por contexto
- **PR_CHECK.md**: puertas que debe pasar un *pull request* para no ser rechazado
- **RELEASING.md**: *tags* `vX.Y.Z` y *releases* no interactivas
- **GIT.md**: configuración inicial de repositorios
- **BACKUPS.md**: políticas de respaldos y operaciones destructivas
- **GLOSSARY.md**: términos técnicos estandarizados
- **CRITICAL_COT_READING.md**: lectura completa de los CoT
- **VAULT.md**: operación con HashiCorp Vault CLI

### 4. Reglas de uso dual (diferentes aplicaciones según contexto)

- **LICENSING.md**: define qué licencia usar según el contexto (personal: GPLv3 de forma predeterminada o MIT; laboral: MIT, con el empleador como titular)
- **CORPORATE.md**: perfil profesional adaptado a cada entorno
- **TEACHING.md**: perfil educativo y de divulgación científica

### 5. Reglas de uso exclusivamente personal

- **ATTRIBUTION.md**: atribución personal en documentos o *scripts* individuales

### 6. Reglas de uso exclusivamente laboral (Kabat One)

- **STYLING.md**: reglas de estilo para documentos Markdown corporativos
- **LATEX.md**: documentos LaTeX con la marca Kabat One
- **MAIL.md**: correos HTML compatibles con OWA
- **BMAIL.md**: correo empresarial en inglés
- **KUBE.md** y **KUBETBS.md**: análisis de clústeres y diagnóstico de microservicios
- **SDD_READINESS.md**: madurez de especificaciones de Confluence para OpenSpec

## Arquitectura: *skills*, CoTs y *rulesets*

```mermaid
sequenceDiagram
    actor U as Usuario
    participant S as Skill<br/>(.agents/skills/)
    participant C as CoT<br/>(cot/)
    participant R as Ruleset<br/>(rulesets/)

    U->>S: /skill argumento1 argumento2
    activate S
    S->>C: lee CoT completo (paso 1 a N)
    activate C
    C->>R: consulta reglas y restricciones
    activate R
    R-->>C: reglas aplicables
    deactivate R
    C-->>S: razonamiento paso a paso
    deactivate C
    S->>U: ejecuta acciones y reporta resultado
    deactivate S
```

- **Skill** (interfaz) — punto de entrada descubierto automáticamente; define *qué hacer* y recibe argumentos
- **CoT** (*middleware*) — cadena de razonamiento paso a paso; define *cómo razonar* para completar la tarea
- **Ruleset** (*backend*) — reglas y restricciones de referencia; define *qué está permitido y qué no*

## Estructura del repositorio

- **rulesets/** — reglas y documentación de referencia (LINGUISTICS.md, COMMITTING.md, etc.)
- **cot/** — cadenas de razonamiento (CoT) para ejecución diaria
- **templates/** — plantillas reutilizables
- **scripts/** — *scripts* de automatización y respaldos
- **docs/** — documentación de procesos (`MAIL.md` y `SYNC.md`)
- **marketplace/** — especificación genérica en OpenSpec de un *marketplace* de *plugins* y *skills* de Claude Code para cualquier organización, con un kit de arranque copiable en [marketplace/kit/](./marketplace/kit/README.md); toda la carpeta va bajo licencia MIT (ver [marketplace/README.md](./marketplace/README.md))
- **.githooks/** — *hooks* de git del repositorio (puerta del CHANGELOG, lint y formato de *commits*); se activan con `npm run hooks:install`
- **.github/** — integración continua (lint, ShellCheck, sintaxis de Python, pruebas de los *scripts*, verificación de `marketplace/` y gitleaks), revisión semanal de ligas y Dependabot
- **.agents/skills/** — *skills* descubribles por agentes IA (ejemplos con `/` de Claude Code, Copilot y Antigravity; en Codex usa `$`):
  - `/commit` — flujo completo de *commits* atómicos con CHANGELOG obligatorio, mensaje en inglés internacional (UK) y atribución `Co-Authored-By` detectada de la sesión activa con `scripts/commit_trailer.py` (Claude Code, Codex, Copilot CLI y Antigravity CLI `agy`)
  - `/hedgedoc-commit` — flujo de *commits* para contribuir a `hedgedoc/hedgedoc` (firma DCO, estilo de mensajes de arriba, CHANGELOG por paquete solo para cambios visibles y sin *push* automático); sustituye a `/commit` y `/changelogger` en ese repositorio
  - `/changelogger` — mantenimiento de CHANGELOG.md con fechas CST, en el idioma principal del repositorio
  - `/pr-check [rama-base]` — verificar que un *pull request* cumple las reglas de `/commit` y `/changelogger` (formato de *commits*, `Co-Authored-By`, CHANGELOG, archivos ajenos, plantilla y OpenSpec) con `scripts/check-pr.sh`, e informar qué lo haría rechazar
  - `/release vX.Y.Z` — publicar *tag* y *release* en GitHub o GitLab con notas derivadas del CHANGELOG
  - `/mr [rama-destino] [draft] [@revisor ...]` — abrir un *merge request* en GitLab o un *pull request* en GitHub desde la rama actual, con los revisores de los argumentos, del `AGENTS.md` o `CODEOWNERS` del repositorio, o del contexto de empresa (`MR_CONTEXTS` en `~/rules/.env`)
  - `/linguistics <archivo>` — aplicar reglas de español mexicano
  - `/context` — detección rápida de contexto de proyecto
  - `/backup` — respaldo con nomenclatura estándar
  - `/licensing` — licenciamiento según el contexto (laboral: MIT a nombre del empleador; personal: GPLv3 o MIT)
  - `/git-init <personal|laboral> <llave> <url> <rama>` — inicializar repo con SSH y comprobar que la llave autentica en la forja del remoto; crea una llave ed25519 si ninguna funciona (mismos argumentos que `scripts/git-init-context.sh`)
  - `/ssh-import <faraday|cad>` — importar llave SSH desde GitHub a un servidor
  - `/mail <owa|mac|graph> <delivery|generic> <asunto>` o `/mail token` — componer y enviar correo HTML compatible con OWA, o revisar el *token* de Graph
  - `/bmail <plantilla> <asunto>` — redactar correo empresarial en inglés con plantillas
  - `/styling <hedgedoc|gitlab|github> [mit|gpl] <archivo>` — aplicar estilo Kabat One a un documento Markdown
  - `/kube <llave> <usuario> <ip> <namespace>` — analizar el estado de un clúster Kubernetes vía SSH
  - `/kubetbs <llave> <usuario> <ip> <namespace> <servicio>` — diagnosticar un microservicio en Kubernetes
  - `/aws-naming <carpeta|archivo>` — normalizar nombres de archivos para S3 y CloudFront
  - `/sdd-readiness <enlace a Confluence>` — evaluar si una especificación está lista para ejecutarse con OpenSpec, incluida Platform Readiness
- **.warp/workflows/** — comandos parametrizados YAML (`Ctrl+Shift+R` en Warp):
  - `backup_file` — respaldar archivo o carpeta
  - `lint_markdown` — ejecutar *markdownlint*
  - `commit_flow` — alternativa manual a `/changelogger` y `/commit`: *commit* y *push* con mensaje de Commits Convencionales (tipo, ámbito opcional y descripción), que aborta si `CHANGELOG.md` no tiene cambios
  - `cst_date` — obtener fecha/hora en CST

## Herramientas y scripts

- Sincronización: scripts/sync_global.sh en macOS, Linux y WSL, y scripts/sync_global.ps1 en Windows nativo (instalan *skills* y *workflows* globales; detalles en [docs/SYNC.md](./docs/SYNC.md))
- Git (tras `git init`): `scripts/git-init-context.sh <personal|laboral> <llave> <url_remota> <rama>` (no interactivo; comprueba la llave contra la forja y, con `--new-key`, crea una ed25519)
- Python con parches vigentes: `scripts/python_check.py`, que importan todos los *scripts* de Python y sale con código 10 en un intérprete sin soporte o sin parches
- Atribución de *commits*: `scripts/commit_trailer.py` (imprime el *trailer* `Co-Authored-By` del modelo de la sesión activa en Claude Code, Codex, Copilot CLI o Antigravity CLI `agy`; `--tool` fuerza la herramienta; `--message-file` imprime la ruta del archivo de mensaje propio de la sesión, para que dos sesiones en paralelo no compartan `/tmp/commit-msg.txt`)
- Verificación de *pull requests*: `scripts/check-pr.sh --base <rama>` (comprueba las puertas de `/commit` y `/changelogger`; se configura por proyecto con `.github/pr-check.conf`; pruebas en `scripts/tests/check-pr.test.sh`)
- Verificación del *marketplace*: `scripts/check-marketplace.sh` (valida las *specs* con OpenSpec, su sincronía con el *change* y el kit de arranque; también corre en el CI)
- Secretos: `scripts/sync_secrets.py` (refleja el `.env` en la sección `RULES_ENV` de `~/.secrets.yaml`, sin imprimir valores; `--check` solo comprueba; `sync_global.sh` lo ejecuta)
- Fecha CST: scripts/cst_date.sh
- Correo vía Graph API: scripts/graph_auth.py (autenticación y caché de *token*; lee `GRAPH_CLIENT_ID` y `GRAPH_TENANT_ID` del `.env`)
- Confluence: scripts/atlassian/ (`confluence-management.sh` para páginas, adjuntos, comentarios al pie y respuestas en ADF, y `find-marked` para ubicar un hilo marcado; `adf_lib.py` para construir y leer ADF; credenciales en `.env`)
- Respaldos:
  - scripts/quick_bkp.sh (copia rápida en la misma carpeta: `archivo_YYYY-MM-DD.ext.bkp`)
  - scripts/backup_file.sh (archivos y carpetas, .tar.zst, *checksum* >=100 MB, log CST)
  - scripts/backup_rsync_snapshot.sh (incrementales diarios con rsync --link-dest)
  - scripts/verify_backups.sh (verificación masiva de .sha256)

## Cómo usar CoT rápidamente

- Todos los CoT: carpeta [cot/](./cot/) (25 archivos)
- Lingüística: [cot/linguistics.md](./cot/linguistics.md) + [LINGUISTICS.md](./rulesets/LINGUISTICS.md)
- *Commits*: [cot/committing.md](./cot/committing.md) + [COMMITTING.md](./rulesets/COMMITTING.md)
- Verificación de *pull requests*: [cot/pr_check.md](./cot/pr_check.md) + [PR_CHECK.md](./rulesets/PR_CHECK.md)
- Contexto de proyecto: [cot/context.md](./cot/context.md)
- CHANGELOG: [cot/changelog.md](./cot/changelog.md)
- *Releases*: [cot/release.md](./cot/release.md) + [RELEASING.md](./rulesets/RELEASING.md)
- Madurez de especificaciones (OpenSpec): [cot/sdd_readiness.md](./cot/sdd_readiness.md) + [SDD_READINESS.md](./rulesets/SDD_READINESS.md)
- Correos HTML: [cot/mail.md](./cot/mail.md) + [MAIL.md](./rulesets/MAIL.md)

## Convenciones de fechas/horas

- Formato: 24 horas, zona «CST (Ciudad de México)».
- **CRÍTICO**: No rotular «CST» a horas UTC sin cálculo; CST = UTC - 6 horas.
- **Verificación obligatoria**: usar `TZ=CST6 date` para obtener tiempo real.
- Zona a usar en *scripts*: TZ=CST6.
- CHANGELOG.md: solo fecha (YYYY-MM-DD), sin hora.

Más detalles: ver [LINGUISTICS.md – Fechas y horas (CST Ciudad de México)](./rulesets/LINGUISTICS.md#fechas-y-horas-cst-ciudad-de-méxico).

### Ejemplos de comandos

```bash
# Fecha (CST) para CHANGELOG.md
TZ=CST6 date +"%Y-%m-%d"

# Fecha y hora (CST) legible
TZ=CST6 date '+%F %H:%M %Z'
LC_TIME=es_MX.UTF-8 TZ=CST6 date '+%-d de %B de %Y, %H:%M (%Z)'

# Verificar cálculo correcto comparando UTC vs CST
echo "UTC: $(date -u '+%H:%M')" && echo "CST: $(TZ=CST6 date '+%H:%M')"
```

Ejemplos de conversión UTC → CST:

- UTC 14:30 → CST 08:30 (14 - 6 = 8)
- UTC 03:15 → CST 21:15 (día anterior, 03 - 6 = -3, entonces 24 - 3 = 21)

## Uso

Estos documentos sirven como referencia para mantener consistencia en:

- metodologías de trabajo técnico
- estándares de infraestructura y documentación
- políticas de licenciamiento
- convenciones lingüísticas y culturales
- aplicación correcta de reglas según el contexto del proyecto

<!-- licence:start -->

---

*Este proyecto fue elaborado por Rodrigo Álvarez (@incognia) y se distribuye bajo la licencia GPLv3. Para más detalles, consulta el archivo LICENSE. Los logotipos de Kabat One y las imágenes de firma de `templates/mail/assets/` quedan excluidos de la GPLv3, y la carpeta `marketplace/` se distribuye bajo MIT: consulta el archivo NOTICE.*

*Copyright © 2026, Rodrigo Ernesto Álvarez Aguilera. Este es software libre bajo los términos de la GNU General Public License v3.*

<!-- licence:end -->
