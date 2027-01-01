# *Marketplace* de *plugins* para Claude Code: especificación genérica

*Última modificación: 1 de enero de 2027, 13:51 (CST)*

Proyecto de OpenSpec que especifica cómo construir **desde cero** un *marketplace* de *plugins* y *skills* de Claude Code para cualquier organización o proyecto. Nace de llevar a *plugins* reutilizables las *skills* personales de este repositorio (`.agents/skills/`, `cot/` y `rulesets/`) y toma como referencia de resultado el *marketplace* `k1`, que es solo un ejemplo de instancia, no un requisito.

> **Aquí no se construye ningún *marketplace*.** Esta carpeta es la referencia: las *specs*, el *change* y el kit que cada organización copia a un repositorio **nuevo y propio**, donde trabaja las tareas y archiva el *change*. Ningún archivo de una instancia vive en `rules`. Así se hizo `k1`: es un *marketplace* ya armado en su propio repositorio, que sigue creciendo ahí y fue la referencia de estas *specs*; una instancia nueva lo consulta como ejemplo, pero no se arma dentro de él.

**Falta un rediseño.** La receta todavía pide demasiado para un *marketplace* personal y le deja al agente escribir los *plugins*. [APRENDIZAJES.md](APRENDIZAJES.md) explica qué salió mal al usarla y qué debe cambiar: *plugins* terminados en el kit, un *script* que arme el *marketplace* y un modo personal mínimo. De esa lista ya están la imagen de CI propia, las *actions* fijadas por *commit* y OpenSpec opcional en modo personal.

## Qué contiene

```text
marketplace/
├── README.md                          # este archivo
├── LICENSE                            # MIT: todo marketplace/, specs y kit
├── APRENDIZAJES.md                    # qué salió mal al usar la receta y qué falta cambiar
├── kit/                               # kit de arranque copiable (su README.md explica cómo usarlo)
│   ├── skeleton/                      # raíz de un marketplace nuevo con un plugin de ejemplo
│   ├── templates/                     # instance.json y encabezados de CHANGELOG por modo
│   └── ci/                            # imagen de CI propia y validaciones para GitHub y GitLab
└── openspec/
    ├── config.yaml                    # contexto y reglas del proyecto (idioma, parámetros)
    ├── .markdownlint.yaml             # hereda el lint del repositorio y admite el formato de OpenSpec
    ├── specs/                         # specs principales: la versión canónica y genérica
    │   ├── marketplace-repository/
    │   ├── cross-cutting-rules/
    │   ├── plugin-git/
    │   ├── plugin-ai/
    │   ├── plugin-sdd/
    │   ├── plugin-llm/
    │   ├── plugin-security/
    │   └── plugin-provision/
    └── changes/
        ├── bootstrap-skill-marketplace/   # plan para construir una instancia nueva
        │   ├── proposal.md                # por qué y qué cambia
        │   ├── design.md                  # decisiones, parámetros y origen de cada skill
        │   ├── tasks.md                   # tareas por plugin, en orden de construcción
        │   └── specs/<capacidad>/spec.md  # deltas ADDED, una por capacidad
        └── archive/
```

Las *specs*, el *proposal*, el *design* y las *tasks* están en inglés internacional (UK), como el código y los *commits*; este README sigue la regla del repositorio y va en español mexicano.

**Licencia:** todo `marketplace/`, *specs* y kit, se distribuye bajo la licencia MIT ([LICENSE](LICENSE)), no bajo la GPLv3 del resto de este repositorio, como declara el [NOTICE](../NOTICE) de la raíz. Así cualquier organización, también una corporativa que licencia su trabajo bajo MIT, puede copiarlo como base de su propio *marketplace* sin heredar el *copyleft*.

## Capacidades

Una capacidad por *plugin* y dos compartidas por todos:

| Capacidad | Qué cubre | Requisitos |
|-----------|-----------|-----------:|
| `marketplace-repository` | Repositorio propio de cada instancia, estructura del repositorio y del catálogo (`marketplace.json`), manifiesto de cada *plugin*, versionado semántico por *plugin*, validación con `claude plugin validate`, instalación por SSH, actualizaciones, revisión por equipo, página de catálogo opcional y los *gates* de tipo de proyecto y de formato | 25 |
| `cross-cutting-rules` | Python con parches de seguridad vigentes, secretos que nunca llegan al repositorio, las salidas ni la conversación, idioma de la conversación según el perfil, fechas para personas según el formato y marcas de tiempo de máquina en UTC, documentación multilingüe sincronizada, comandos no interactivos, confirmación antes de publicar o crear, firma del contenido saliente desde el perfil y llaves SSH ed25519 (las de otro algoritmo se recomienda cambiarlas, sin bloquear) | 20 |
| `plugin-git` | Perfil e identidad (`/git:init`, con datos de la compañía en modo corporativo y una llave válida por forja de cada repositorio objetivo, generada si hace falta), CHANGELOG en UTC (`/git:changelog`) y en hora local (cadena POSIX) con el idioma del repositorio (`/git:changelogger`), elegidos por el *gate* de formato, con viñetas que cubren todo el diff y título del día corregible solo con orden explícita, *commits* atómicos con su *gate*, sin líneas ajenas y con luz verde opcional de un orquestador (`/git:commit`), aviso de copias viejas del *plugin*, *merge requests* y *pull requests* (`/git:mr`), *releases* (`/git:release`), verificación de *pull requests* (`/git:pr-check`) y licencia (`/git:license`: una fija en modo corporativo, a elegir por repositorio en modo personal), en GitLab y GitHub, sin repetir lo que la política de Git del `AGENTS.md` ya resolvió | 43 |
| `plugin-ai` | `AGENTS.md` como única fuente de instrucciones y un `CLAUDE.md` de texto que lo importa (`/ai:init`) | 6 |
| `plugin-sdd` | Evaluación de una especificación de la wiki para OpenSpec, publicada como comentario solo tras confirmar (`/sdd:readiness`) | 6 |
| `plugin-llm` | Bifurcar sesiones de agentes de código a otra máquina por SSH (`/llm:fork-session`) | 8 |
| `plugin-security` | Escaneos de solo lectura (local, por SSH y en CI) con un contrato común `summary.json`, canon de seguridad, impacto de CVE y reportes | 20 |
| `plugin-provision` | Escaneo de capacidad, formulario validado, canon de nombres, secretos por la entrada estándar y plan confirmado antes de crear | 12 |

`git` y `ai` van siempre; `sdd`, `llm`, `security` y `provision` son opcionales y cada instancia elige cuáles incluye.

## *Gates* de la instancia

Antes de construir cualquier *plugin*, la instancia pasa dos *gates*; sin esas decisiones no avanza ninguna tarea.

### Tipo de proyecto: corporativo o personal

`{PROJECT_MODE}` decide cuántos datos lleva cada perfil y a nombre de quién va todo:

| | `corporate` | `personal` |
|---|---|---|
| `{ORG}` | La compañía | La persona |
| Perfil de `/git:init` | Nombre, usuario de la forja, correo corporativo, llave SSH, idioma y `{COMPANY_FIELDS}`: equipo, rol, puesto y firma de correo | Nombre, usuario de la forja, correo, llave SSH e idioma |
| Correo de los *commits* | Solo `{EMAIL_DOMAINS}`; se rechazan los personales | Cualquiera que sea de la persona |
| Licencia | La de la compañía (p. ej. MIT) a su nombre legal | La de la persona (p. ej. GPLv3) a su nombre |
| Firma en comentarios, reportes y correos | Nombre, puesto, rol, compañía y firma de correo | Solo el nombre |
| Revisión | Equipos `{TEAMS}`, revisión cruzada y `CODEOWNERS` | Un solo dueño, sin reglas de equipo |

El nombre y la razón social de la compañía son parámetros de la instancia: nadie los teclea. Cada usuario solo agrega una vez su equipo, rol, puesto y firma.

### Formato: regional o multinacional

`{FORMAT_MODE}` decide las fechas y el idioma de los CHANGELOG:

| | `multinational` | `regional` (por ejemplo, México) |
|---|---|---|
| Cuándo | Equipos en varias zonas horarias (recomendado) | Toda la organización en una región |
| Fechas del CHANGELOG | UTC | `{LOCAL_TZ}`, p. ej. `CST6` |
| Idioma del CHANGELOG y de las notas de *release* | inglés UK | el idioma principal del repositorio; si nada lo indica, `{REGION_LANGUAGE}` (español mexicano) |
| *Skill* predeterminada | `/git:changelog` | `/git:changelogger` |
| *Commits* y títulos de *merge requests* | inglés UK | inglés UK |
| Comentarios en la wiki | inglés UK | inglés UK |
| Marcas de tiempo de máquina (`summary.json`, cachés) | UTC, ISO 8601 | UTC, ISO 8601 |

Los *commits* van **siempre** en inglés internacional (UK), sin importar el idioma del CHANGELOG, del README o del `AGENTS.md`; por eso su idioma no es un parámetro.

El modo solo decide el formato de los CHANGELOG **nuevos**: uno existente conserva la convención que declara su encabezado, y los dos formatos nunca se mezclan en un archivo. `{LOCAL_TZ}` se escribe como cadena POSIX completa, nunca como nombre IANA (`America/Mexico_City`): Git Bash en Windows no trae la base de zonas horarias y de 18:00 a 23:59 fecharía la entrada al día siguiente, como advierte `rulesets/LINGUISTICS.md`. Una región sin horario de verano usa un desfase fijo (`CST6` para la Ciudad de México); una con horario de verano incluye sus reglas (Israel: `IST-2IDT,M3.4.4/26,M10.5.0`), porque un desfase fijo daría la hora mal la mitad del año. El detalle está en la decisión D12 de [design.md](openspec/changes/bootstrap-skill-marketplace/design.md#d12-format-gate-regional-or-multinational).

## Parámetros

Todo valor propio de una organización aparece en las *specs* como un parámetro entre llaves, por ejemplo `{MARKETPLACE}`, `{GIT_HOST}`, `{EMAIL_DOMAINS}`, `{DOC_TRANSLATIONS}`, `{LOCAL_TZ}`, `{CONFIG_DIR}` o `{ENV_PREFIX}`. La tabla completa, con el significado de cada uno y el valor de una organización ficticia como ejemplo, está en [design.md](openspec/changes/bootstrap-skill-marketplace/design.md#parameters).

Este repositorio es público: ni las *specs* ni el ejemplo llevan direcciones internas, nombres de máquinas, rutas de secretos ni proyectos internos de ninguna organización.

## Cómo armar un *marketplace* en su propio repositorio

```mermaid
flowchart LR
    A["rules en un tag<br/>kit + change"] -->|copiar kit y change| B["repositorio nuevo<br/>openspec/changes/"]
    B -->|gates, parámetros<br/>y plugins| C["openspec validate --strict"]
    C -->|tasks.md| D["marketplace construido"]
    D -->|openspec archive| E["specs de la instancia"]
```

1. Crea en tu forja el repositorio nuevo del *marketplace* y clónalo: todos los pasos siguientes corren en él, nunca en `rules`. Elige un *tag* del repositorio público `rules`, o de tu *fork*, y clónalo aparte; la dirección y el *tag* serán `{ORIGIN_URL}` y `{ORIGIN_REF}` en tu `design.md`:

   ```bash
   git clone --depth 1 --branch <tag> https://github.com/incognia/rules.git ../rules-origin
   ```

2. Desde la raíz del repositorio nuevo, copia el kit de arranque (MIT, como todo `marketplace/`; los detalles están en `marketplace/kit/README.md`). No se copia `kit/` entero: solo `skeleton/` va tal cual a la raíz, y `templates/` y `ci/` se toman pieza por pieza:
   - `kit/skeleton/` es la raíz del *marketplace*: `.claude-plugin/marketplace.json`, un *plugin* de ejemplo (la *skill* `hello` en línea y `report` con *fork*, con `scripts/` y `references/`), `scripts/python_check.py` con sus pruebas, `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, `RELEASING.md`, `README.md` y `.gitignore`;
   - de `kit/templates/`, el `instance.*.json` del modo de proyecto (como `scripts/instance.json` del *plugin* `git`) y el `CHANGELOG.*.md` del modo de formato;
   - de `kit/ci/`, la imagen de CI y el CI de tu forja, en dos cambios (sección «CI sin descargas» del README del kit).

   ```bash
   cp -R ../rules-origin/marketplace/kit/skeleton/. .
   ```

   Después inicializa OpenSpec 2.4.2 o posterior, que necesita Node.js 22.20 o posterior, según el tipo de proyecto:

   - **`corporate`:** el flujo de OpenSpec es obligatorio y sus *skills* van dentro del repositorio. Los dos `openspec config set` cambian tu configuración personal de OpenSpec en esa máquina, para todos tus proyectos: hacen falta porque la *skill* que verifica un *change* no se instala por omisión. Si ya tienes una lista propia de *workflows*, agrégale `verify` en lugar de sustituirla; `openspec config list` la muestra.

     ```bash
     openspec config set profile custom
     ```

     ```bash
     openspec config set workflows '["propose","explore","apply","update","sync","archive","verify"]'
     ```

     ```bash
     openspec init --tools claude --scope project .
     ```

   - **`personal`:** OpenSpec solo hace falta para trabajar este *change*. Este comando no instala *skills* ni cambia tu configuración; borra también la sección «Changes (OpenSpec)» de `AGENTS.md` y su línea en `CONTRIBUTING.md`. Si prefieres adoptar el flujo, usa los comandos de `corporate`.

     ```bash
     openspec init --tools none .
     ```

   Por último, copia el *change*:

   ```bash
   cp -R ../rules-origin/marketplace/openspec/changes/bootstrap-skill-marketplace openspec/changes/
   ```

3. Pasa los dos *gates* (`{PROJECT_MODE}`; `{FORMAT_MODE}` y, si es `regional`, `{LOCAL_TZ}` y `{REGION_LANGUAGE}`), llena el resto de la tabla de parámetros del `design.md` copiado y define `{PLUGINS}`; borra las *specs* delta y las tareas de los *plugins* opcionales que no vayas a incluir.
4. Valida el *change* instanciado:

   ```bash
   openspec validate bootstrap-skill-marketplace --strict
   ```

5. Trabaja `tasks.md` en orden (parámetros, repositorio, reglas compartidas, `git`, los demás *plugins*, CI y verificación).
6. Al terminar, archiva el *change*: las *specs* principales de la instancia son el resultado.

   ```bash
   openspec archive bootstrap-skill-marketplace --yes
   ```

## Mantenimiento en este repositorio

Aquí el *change* no se archiva: es la plantilla que se copia. Las *specs* principales son exactamente lo que produce archivarlo, así que un requisito se edita, con la misma edición, en los dos lugares y en el mismo *commit*; nunca se regeneran las *specs* sobrescribiéndolas.

Una sola verificación cubre todo: `openspec validate --all --strict`, que las *specs* principales sigan iguales al *change* archivado en una copia temporal, y las pruebas del kit. También corre en el CI de este repositorio, con la versión de OpenSpec fijada en `package.json`:

```bash
bash scripts/check-marketplace.sh
```

OpenSpec escribe requisitos y escenarios sin línea en blanco después del encabezado, así que `openspec/.markdownlint.yaml` hereda la configuración del repositorio y solo desactiva MD022 y MD032 en esa carpeta.

## Referencias

- Origen: las *skills* `git-init`, `changelogger`, `commit`, `mr`, `release`, `licensing` y `sdd-readiness` de [.agents/skills/](../.agents/skills/), con sus CoT en [cot/](../cot/) y sus reglas en [rulesets/](../rulesets/) (`COMMITTING.md`, `LINGUISTICS.md`, `LICENSING.md`, `RELEASING.md`, `SDD_READINESS.md`). La relación de cada *skill* con su origen está en [design.md](openspec/changes/bootstrap-skill-marketplace/design.md#origin-of-each-skill).
- OpenSpec: <https://github.com/Fission-AI/OpenSpec>.
