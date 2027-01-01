# Kit de arranque del *marketplace*

*Última modificación: 1 de enero de 2027, 13:51 (CST)*

Esqueleto copiable para levantar un *marketplace* de *plugins* de Claude Code desde cero. Las *specs* de [../openspec/](../openspec/) dicen **qué** debe cumplir el *marketplace*; este kit trae **con qué empezar**: un repositorio mínimo que ya pasa `claude plugin validate`, con un *plugin* de ejemplo, las plantillas y el CI.

Todo `marketplace/` se distribuye bajo la licencia MIT ([../LICENSE](../LICENSE)), aunque el resto del repositorio es GPLv3, para que también sirva de base a una instancia laboral.

## Qué contiene

```text
kit/
├── skeleton/                          # se copia tal cual a la raíz del repositorio nuevo
│   ├── .claude-plugin/marketplace.json    # catálogo con un plugin de ejemplo
│   ├── plugins/example/                   # plugin mínimo: una skill en línea y una en subagente
│   ├── scripts/python_check.py            # comprobación de Python con parches vigentes
│   ├── tests/                             # pruebas de la comprobación, las copias y el script de ejemplo
│   ├── AGENTS.md, CLAUDE.md               # instrucciones para agentes (CLAUDE.md solo importa AGENTS.md)
│   ├── CONTRIBUTING.md, RELEASING.md      # cómo publicar un plugin y la lista de cada release
│   ├── README.md                          # instalación, tabla de plugins y actualizaciones
│   └── .gitignore
├── templates/
│   ├── instance.corporate.json            # los dos gates para una instancia laboral
│   ├── instance.personal.json             # los dos gates para una instancia personal
│   ├── CHANGELOG.multinational.md         # encabezado canónico en UTC e inglés (UK)
│   └── CHANGELOG.regional.md              # encabezado canónico en hora local y español mexicano
└── ci/
    ├── image/                             # imagen de CI: Containerfile, bases.sh y build.sh
    ├── github-image.yaml                  # GitHub: job que construye la imagen
    ├── github.yaml                        # GitHub: validaciones sobre esa imagen
    ├── gitlab-ci-image.yaml               # GitLab: job que construye la imagen
    └── gitlab-ci.yaml                     # GitLab: validaciones sobre esa imagen
```

## Cómo usarlo

1. Crea en tu forja un repositorio nuevo, propio del *marketplace*: nunca se arma dentro de `rules`, que solo es la referencia, ni en el repositorio de otra instancia. Desde la raíz de ese repositorio nuevo, copia el esqueleto y el *change* de OpenSpec, como indica [../README.md](../README.md):

   ```bash
   cp -R ~/rules/marketplace/kit/skeleton/. .
   ```

   En modo `corporate`, ahí mismo se instalan las *skills* de OpenSpec dentro del repositorio, en `.agents/skills/`, con enlaces en `.claude/skills/`: haz *commit* de las dos carpetas y de `openspec/config.yaml`, que guarda esa elección, para que quien clone el *marketplace* ya las tenga.
   - En Windows, Git puede dejar esos enlaces como archivos de texto; `openspec update` debería volver a escribirlos, pero no se ha probado en Windows.
   - Al subir de versión OpenSpec, corre `openspec update` en el mismo cambio.

   En modo `personal` no se instalan, salvo que adoptes ese flujo: borra entonces la sección «Changes (OpenSpec)» de `AGENTS.md` y su línea en `CONTRIBUTING.md`.

2. Decide los dos *gates* y copia la plantilla que corresponda como `plugins/git/scripts/instance.json` cuando construyas el *plugin* `git`. Además de los *gates*, la plantilla lleva la forja principal (`forge_host`), los espacios de nombres cuyos repositorios son de la organización (`org_namespaces`) y el idioma del pie de licencia (`licence_footer_language`):

   | *Gate* | Opciones | Plantilla de ejemplo |
   |--------|----------|----------------------|
   | Tipo de proyecto | `corporate` (una licencia fija, normalmente MIT) o `personal` (alterna entre las licencias permitidas, por ejemplo GPLv3 y MIT) | `instance.corporate.json`, `instance.personal.json` |
   | Formato | `multinational` (UTC, inglés UK) o `regional` (hora local como cadena POSIX, por ejemplo `CST6`, e idioma de la región) | `CHANGELOG.multinational.md`, `CHANGELOG.regional.md` |

3. Sustituye los valores de ejemplo: `example` y `Example Organisation` en los dos manifiestos, los `<marcadores>` de `AGENTS.md` y `README.md`, y `ENV_PREFIX` en **todas** las copias de `python_check.py`.
4. Copia el encabezado de `CHANGELOG.md` de tu formato y pon en marcha el CI como indica [CI sin descargas](#ci-sin-descargas).
5. Valida y prueba:

   ```bash
   claude plugin validate .
   ```

   ```bash
   claude plugin validate ./plugins/example
   ```

   ```bash
   python3 -m unittest discover -s tests
   ```

6. Sigue `tasks.md` del *change*: el primer *plugin* real es `git`; cuando exista, borra `plugins/example/` y su entrada del catálogo.

## CI sin descargas

Ninguna validación instala ni descarga herramientas al correr: Python, git, Node.js, Claude Code y Gitleaks van en una imagen propia, que las validaciones usan por *digest*. Solo el *job* que la construye sale a internet; si falla, las validaciones siguen con el *digest* que ya tienen.

Como el *digest* no existe hasta la primera construcción, un *marketplace* nuevo arranca en dos cambios:

1. **La imagen.** Copia `ci/image/` a `ci/` y el *job* que la construye; después sustituye sus `<marcadores>`, integra el cambio y espera el *digest* que imprime el *job*.
   - **GitHub:** `ci/github-image.yaml` a `.github/workflows/ci-image.yaml`.
   - **GitLab:** `ci/gitlab-ci-image.yaml` a `ci/image.gitlab-ci.yml`, y un `.gitlab-ci.yml` con solo esto:

     ```yaml
     include:
       - local: ci/image.gitlab-ci.yml
     ```

2. **Las validaciones.** Copia `ci/github.yaml` a `.github/workflows/ci.yaml`, o `ci/gitlab-ci.yaml` a `.gitlab-ci.yml`, con el *digest* y tu *runner*.

Mientras tanto, valida a mano como en el paso 5. Ten en cuenta:

- **Nunca construyas la imagen en tu computadora:** solo el *job*, en un *runner* con Docker.
- **Las sumas del `Containerfile` son para Linux x64.** En otra arquitectura, cámbialas.
- **Para subir una versión,** cambia primero `ci/` y, cuando salga la imagen, el *digest* de las validaciones.
- **Secretos en ramas sin revisar:** la validación `secrets` solo revisa la historia de la rama que se valida, para que una fuga en otra rama no bloquee a las demás. Por eso, nadie detecta un secreto en una rama que nunca abre un *pull request* o *merge request*.
- **Las *actions* de GitHub van fijadas por *commit*,** con su versión en un comentario: un *tag* puede moverse a otro código. Al subir una, cambia las dos cosas; Dependabot puede proponerlo en tu repositorio.
- **GitHub y los *forks*:** si la imagen es privada, un *pull request* desde un *fork* puede no tener permiso para leerla.

## Convenciones que el esqueleto ya aplica

- **El modelo conversa y decide; los *scripts* actúan y validan.** Cada *script* imprime un solo objeto JSON por la salida estándar, los errores por la salida de error como `ERROR [campo] motivo`, y documenta sus códigos de salida en el encabezado.
- **`${CLAUDE_PLUGIN_ROOT}` se sustituye en `SKILL.md`, pero no existe como variable en Bash.** Cada comando lleva la ruta completa, y los archivos de `references/` se nombran por ruta completa: una liga relativa de Markdown no funciona desde una *skill*.
- **`context: fork` solo para *skills* que no necesitan la conversación** (como un CHANGELOG). Una *skill* de *commits* nunca corre en subagente, porque su *trailer* lee la sesión principal.
- **La versión vive solo en `plugin.json`** y cambia en cada *release*; la entrada del catálogo nunca lleva versión.
- **`python_check.py` es idéntico en todas sus copias**; las pruebas y el CI lo comparan. Sus mínimos son los vigentes a diciembre de 2026: revísalos al instanciar.

## Verificación en este repositorio

`scripts/check-marketplace.sh`, que también corre en el CI, valida las *specs*, su sincronía con el *change* y este kit (copias, JSON, pruebas, que ninguna validación del CI descargue herramientas y que las *actions* vayan por *commit*):

```bash
~/rules/scripts/check-marketplace.sh
```

Las plantillas de GitHub se probaron el 29 de diciembre de 2026 en un repositorio real, con `actions/checkout@v7`; el *commit* que fijan ahora es el de ese *tag*, pero no se han vuelto a correr; las de GitLab todavía no: confirma en tu *runner* que `claude plugin validate` corre sin autenticación antes de depender de él.
