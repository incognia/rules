# Historial de cambios

**Nota:** Todas las fechas están en zona horaria CST de Ciudad de México (UTC-6).

<!-- markdownlint-disable MD013 MD024 MD022 MD032 -->
## [2027-01-01] - Preparar la receta del *marketplace* para la versión 0.3.0

- feat: aplicar y archivar el *change* `prepare-v0-3-0-recipe` (`marketplace/openspec/changes/archive/2027-01-01-prepare-v0-3-0-recipe/`) para corregir `main` antes de publicar `v0.3.0`: hacer que OpenSpec sea obligatorio solo en el modo `corporate` y, en el modo `personal`, únicamente si su dueño lo adopta, con los primeros pasos de `marketplace/README.md` y de `marketplace/kit/skeleton/AGENTS.md` y `CONTRIBUTING.md` que distinguen ambos casos (en la *spec* principal `marketplace/openspec/specs/marketplace-repository/spec.md` y, con el mismo texto, en el delta de `bootstrap-skill-marketplace`, con «Changes are worked through OpenSpec» y «Dedicated marketplace repository» modificados y «External CI actions are pinned by commit» agregado); agregar el parámetro `{ORIGIN_URL}` con la dirección del repositorio de origen, para que un *fork* pueda serlo sin editar la receta en varios lugares; corregir en `design.md` la decisión D12 para que el idioma de un CHANGELOG regional siga a la *spec* de `plugin-git` (idioma principal del repositorio, con `{REGION_LANGUAGE}` como último recurso); fijar por *commit* las *actions* de GitHub de `marketplace/kit/ci/github.yaml` y `github-image.yaml`, con la versión en un comentario, y hacer que `scripts/check-kit-ci.sh` (con sus pruebas en `scripts/tests/check-kit-ci.test.sh`) rechace una *action* por *tag*, rama o *hash* corto; indicar en `marketplace/README.md` que OpenSpec 2.4.2 exige Node.js 22.20 o posterior; renombrar un paso en `scripts/check-marketplace.sh`; y agregar a `marketplace/README.md` un aviso de lo que falta rediseñar, con enlace a `marketplace/APRENDIZAJES.md`, y los ajustes de `proposal.md` y `tasks.md` de `bootstrap-skill-marketplace`; explicar en `marketplace/kit/README.md` los dos modos y las *actions* fijadas por *commit*, y actualizar la fecha de «Última modificación» de los dos README

## [2026-12-31] - Alinear el kit del *marketplace* con OpenSpec 2.4 y con su flujo de trabajo

- feat: aplicar y archivar el *change* `align-kit-with-openspec-2-4` (`marketplace/openspec/changes/archive/2026-12-31-align-kit-with-openspec-2-4/`) para alinear la receta del *marketplace* con su flujo de trabajo actual: subir `@fission-ai/openspec` de 1.16.1 a 2.4.2 en `package.json` y `package-lock.json`, con la línea en blanco que esa versión escribe tras «Purpose» en las ocho *specs* principales de `marketplace/openspec/specs/` (`cross-cutting-rules`, `marketplace-repository`, `plugin-ai`, `plugin-git`, `plugin-llm`, `plugin-provision`, `plugin-sdd` y `plugin-security`), para que `scripts/check-marketplace.sh` siga viéndolas iguales al archivar; agregar a `plugin-git` (en la *spec* principal y en el delta de `bootstrap-skill-marketplace`) el requisito «Fixed sections in the request description», con sus cinco escenarios, y modificar «Request content from real changes», de modo que la descripción que escribe `/git:mr` lleve cinco secciones fijas (qué hace y por qué, cambios, al fusionar, validación, y riesgo y cómo revertir), con la tabla «Sections of a request description» y la fila de `/git:mr` en `design.md` y la tarea 4.10 de `tasks.md`; agregar a `marketplace-repository` el requisito «Changes are worked through OpenSpec», con sus cuatro escenarios, que exige trabajar todo cambio de un *plugin*, un *script* o el CI con las *skills* de OpenSpec (proponer, aplicar, verificar y archivar), y reflejarlo en `marketplace/kit/skeleton/AGENTS.md` (sección «Changes (OpenSpec)»), `marketplace/kit/skeleton/CONTRIBUTING.md`, `marketplace/kit/README.md` (instalación de las *skills* en `.agents/skills/` con enlaces en `.claude/skills/`), `marketplace/README.md` (`openspec config set` y `openspec init --tools claude --scope project .` con OpenSpec 2.4.2 o posterior), `design.md` (paso 1 de la instancia nueva) y las tareas 2.1 y 2.4 de `tasks.md`; actualizar la fecha de «Última modificación» de los dos README

## [2026-12-29] - Corregir las plantillas de CI del kit del *marketplace* tras probarlas en GitHub

- docs: archivar el *change* `bake-kit-ci-image`, moviéndolo de `marketplace/openspec/changes/bake-kit-ci-image/` a `marketplace/openspec/changes/archive/2026-12-29-bake-kit-ci-image/` con su `tasks.md` en 4.4 hecha y 4.3 sin marcar, porque las plantillas de GitLab quedan sin probar por decisión de Rodrigo (el `README.md` del kit ya lo dice); integrar sus tres requisitos agregados («CI jobs download nothing when they run», «CI image built from pinned pieces» y «Blocking checks are justified in writing») y el modificado de imágenes de CI glibc, ahora por *digest* y con el cliente del *job* de construcción como única excepción (con el escenario «Client of the build job»), en la *spec* principal `marketplace/openspec/specs/marketplace-repository/spec.md` y, con el mismo texto, en el delta `marketplace/openspec/changes/bootstrap-skill-marketplace/specs/marketplace-repository/spec.md`
- docs: aclarar en `marketplace/kit/README.md`, en la lista de «CI sin descargas», que la validación `secrets` solo revisa la historia de la rama que se valida, de modo que nadie detecta un secreto en una rama que nunca abre un *pull request* o *merge request*, y actualizar su fecha de «Última modificación»
- fix: corregir las plantillas de CI del kit del *marketplace* con lo que salió de probarlas en un repositorio real de GitHub: `marketplace/kit/ci/image/build.sh` reintenta hasta tres veces cada subida (la copia de las bases y la imagen), porque el registro de GitHub negó dos veces la primera subida de un paquete nuevo y una falta real de permiso sigue fallando en el tercer intento; en la validación `secrets` de `marketplace/kit/ci/github.yaml` y `marketplace/kit/ci/gitlab-ci.yaml`, Gitleaks revisa solo la historia de la rama (`--log-opts=HEAD`), porque antes un secreto en otra rama bloqueaba los *pull requests* de las demás, y muestra el archivo y la regla con el valor oculto (`--verbose` con `--redact`); `marketplace/kit/README.md` dice ahora que las plantillas de GitHub se probaron el 29 de diciembre de 2026 y las de GitLab todavía no, con la fecha de «Última modificación»; la tarea 4.2 de `bake-kit-ci-image` sigue abierta por GitLab

## [2026-12-28] - Proponer una imagen de CI propia para el kit del *marketplace*

- feat: hacer que las plantillas de CI del kit del *marketplace* ya no descarguen herramientas al correr: sus *jobs* usan por *digest* una imagen propia que construye un *job* aparte; agregar `marketplace/kit/ci/image/` (`Containerfile`, `bases.sh` con las bases por *digest* y `build.sh`, compartido por ambas forjas), `marketplace/kit/ci/github-image.yaml` y `marketplace/kit/ci/gitlab-ci-image.yaml` (el *job* que construye la imagen), `scripts/check-kit-ci.sh` y `scripts/tests/check-kit-ci.test.sh` (fallan si una validación descarga algo o usa una imagen sin *digest*; los corre `scripts/check-marketplace.sh`); cambiar `github.yaml` y `gitlab-ci.yaml` para que usen la imagen propia por *digest* (en GitLab, Gitleaks deja Alpine y revisa todo el historial), `marketplace/kit/README.md` y `marketplace/README.md` (arranque en dos cambios), la sección «CI» de `marketplace/kit/skeleton/AGENTS.md`, los tres parámetros `{CI_RUNNER}`, `{CI_BUILD_RUNNER}` y `{CI_REGISTRY}` en `design.md` y la tarea 10.2 de `tasks.md` del *change* `bootstrap-skill-marketplace`, y marcar las tareas 1.1 a 4.1 de `bake-kit-ci-image`; las plantillas aún no se han ejecutado en una forja (queda pendiente la tarea 4.2)
- docs: agregar el *change* `bake-kit-ci-image` (`marketplace/openspec/changes/bake-kit-ci-image/`: `.openspec.yaml`, `proposal.md`, `tasks.md` y el delta `specs/marketplace-repository/spec.md`, con tres requisitos agregados y uno modificado): los *jobs* de las plantillas de CI del kit no descargan herramientas al correr, sino que usan por *digest* una imagen propia, definida con bases por *digest* y herramientas por versión y suma de verificación, que construye un *job* aparte en la rama predeterminada y publica en `{CI_REGISTRY}`; agrega los parámetros `{CI_RUNNER}`, `{CI_BUILD_RUNNER}` y `{CI_REGISTRY}`, exige que cada validación que bloquea diga por escrito el riesgo que evita, de qué depende y qué pasa si se cae, y matiza que las imágenes de CI sean glibc con la única excepción del cliente del *job* de construcción; es solo una propuesta: las plantillas, el kit y la *spec* principal no cambian

## [2026-12-16] - Evitar el calco «comprometer» en las reglas de lingüística

- feat: agregar a `rulesets/LINGUISTICS.md` (lista «Calcos del inglés») la línea «Comprometer» (*to commit*) → «*commit*» en cursiva o «hacer *commit*», y «comprometido» → «con *commit*» o «confirmado», y a `cot/linguistics.md` (paso 2, calcos frecuentes) que se diga «*commit*» en cursiva o «hacer *commit*» y nunca «comprometer» ni «comprometido», porque «comprometer» es un calco del inglés que Rodrigo pidió evitar

## [2026-12-15] - Registrar los aprendizajes de la iteración `agora` en la receta del *marketplace*

- docs: agregar `marketplace/APRENDIZAJES.md`, que recoge lo que salió mal al construir `agora`, el *marketplace* personal de FaradaySTEM, a partir de esta receta (tamaño desproporcionado, CI en cada *push*, herramientas descargadas en cada corrida, versiones flotantes, una receta peor que su referencia `k1`, infraestructura para un defecto de una línea y un agente que se adelantó), sus causas raíz y lo que la receta debe cambiar (kit con *plugins* terminados, un *script* que construye en lugar de un agente que interpreta, modo personal mínimo, CI de equipo corregido y reglas de arreglo mínimo y de versiones exactas en el `AGENTS.md` del kit), con los siguientes pasos; no se borra ni se cambia nada más hasta corregir la receta

## [2026-12-14] - Subir los mínimos de Python y reforzar el CI con la versión más reciente del parche y con Gitleaks sin licencia

- ci: reemplazar en `marketplace/kit/ci/github.yaml` la acción oficial `gitleaks/gitleaks-action@v3.0.0`, que exige una llave de licencia en las organizaciones, por el binario MIT de Gitleaks 8.30.1: se descarga del lanzamiento oficial, se comprueba con su suma SHA-256 fijada y escanea todo el historial con `gitleaks git --redact --no-banner .`, sin imprimir los valores de los secretos
- ci: agregar `check-latest: true` a `actions/setup-python` en `.github/workflows/ci.yaml` (trabajo `marketplace`) y en `marketplace/kit/ci/github.yaml`, porque el *runner* puede traer en caché un parche de Python por debajo del mínimo de `python_check.py` y el trabajo fallaría sin que el código cambie
- fix: subir los mínimos de `python_check.py` de 3.14.10 a 3.14.11 y de 3.15.2 a 3.15.3, con la fecha «diciembre de 2026» en su comentario, de forma idéntica en `scripts/python_check.py`, `scripts/atlassian/python_check.py`, `marketplace/kit/skeleton/scripts/python_check.py` y `marketplace/kit/skeleton/plugins/example/scripts/python_check.py`, y reflejarlo en la fila de `{PYTHON_MINIMUMS}` de `design.md` del *change* `bootstrap-skill-marketplace`, en la nota de `python_check.py` de `marketplace/kit/README.md` (con su fecha de «Última modificación») y en la fecha de «Última modificación» de ese archivo

## [2026-12-13] - Poner un ejemplo ficticio en la tabla de parámetros del *marketplace*, fijar GPLv3 como licencia predeterminada del ejemplo personal y avisar de los datos personales del origen

- docs: agregar a `marketplace/openspec/changes/bootstrap-skill-marketplace/tasks.md` el párrafo «Personal data of the origin», que pide a quien porte un archivo del origen reemplazar nombres, correos, cuentas, nombres de llaves, zonas horarias, rutas `~/rules/` y tecnologías de la pila del autor por los parámetros de la instancia y buscarlos en el resultado antes del *commit*, y concretar los casos conocidos: la tarea 2.0 aclara que `scripts/git-init-context.sh` lleva fijos el nombre, los dos correos, las cuentas de la forja y las llaves del autor, la 4.12b que la revisión de fechas futuras de `scripts/check-pr.sh` fija la hora de la Ciudad de México (`TZ=CST6`) y debe usar UTC o `{LOCAL_TZ}` según `{FORMAT_MODE}`, y la 6.2 que la rúbrica de `sdd` reemplaza la pila del autor (Argo CD, Istio, Vault) y las rutas `~/rules/.env` y `~/rules/scripts/`
- docs: fijar GPLv3 como licencia predeterminada del ejemplo de una instancia `personal`, igual que en el origen: en el escenario «New personal repository» de `marketplace/openspec/specs/plugin-git/spec.md` y de su delta `marketplace/openspec/changes/bootstrap-skill-marketplace/specs/plugin-git/spec.md`, la instancia permite `GPL-3.0-or-later` y `MIT`, en ese orden, y la *skill* ofrece GPLv3 por omisión; en `design.md` del mismo *change*, la fila de `{LICENCES}` de la tabla de parámetros lista `GPL-3.0-or-later` antes de `MIT` y la fila de «Licence» de la tabla de modos pone «GPLv3 by default, and MIT»
- docs: reemplazar en `marketplace/openspec/changes/bootstrap-skill-marketplace/design.md` la columna de la instancia de referencia `k1` de la tabla de parámetros por una organización ficticia (columna «Example (fictional instance)», con `example`, `example-org`, `example.com`, `~/.config/example/`, `EXAMPLE_` y valores genéricos para el gestor de documentos, el canal de seguridad, el proyecto de escaneo y el hipervisor), con la nota de que los valores de la instancia no se registran ahí, y cambiar a esa misma idea el párrafo «Parámetros» de `marketplace/README.md` y la regla de `design` de `marketplace/openspec/config.yaml` (y su contexto), que dejan de pedir el valor de la instancia de referencia; actualizar la fecha de «Última modificación» de `marketplace/README.md`

## [2026-12-12] - Dejar `marketplace/` solo con el *bootstrap* genérico, tras proponer e integrar *changes* de `provision` y `git` que se mudaron al repositorio de su instancia, y corregir las reglas de *tasks* de OpenSpec

- docs: limpiar `marketplace/`, que vuelve a contener solo el *bootstrap* genérico, porque los *changes* de OpenSpec que venían del trabajo de una instancia se mudan al repositorio de esa instancia y salen de aquí: borrar de `marketplace/openspec/changes/` los tres propuestos (`add-ephemeral-range-to-provision`, `define-git-plugin-stable-release` y `scan-secrets-before-push`) y los dos archivados hoy (`archive/2026-12-12-ledger-sees-worktrees-and-variables` y `archive/2026-12-12-support-cluster-nodes-in-provision`); devolver a su contenido anterior a esos *changes* las *specs* principales `marketplace/openspec/specs/plugin-git/spec.md` y `plugin-provision/spec.md` (esta regresa a 12 requisitos), sus dos deltas en `marketplace/openspec/changes/bootstrap-skill-marketplace/specs/`, la tabla de parámetros de `design.md` del mismo *change* (sin las siete filas añadidas) y `marketplace/README.md` (árbol, tabla y párrafo de «Mantenimiento», con la fecha de «Última modificación» como único cambio que se conserva); se conserva la corrección de `marketplace/openspec/config.yaml` y no se reescribe el historial
- fix: rediseñar el *change* propuesto de secretos del *plugin* `git` con otro criterio, hacer más fácil el *commit* en lugar de exigir requisitos, y renombrarlo de `marketplace/openspec/changes/block-secrets-before-push/` a `marketplace/openspec/changes/scan-secrets-before-push/` (`.openspec.yaml`, `proposal.md`, `tasks.md` y el delta `specs/plugin-git/spec.md`; `proposal.md` y `tasks.md` se reescriben y el delta queda con seis requisitos agregados y uno modificado): ante un secreto, `/git:commit` y el *hook* `pre-push` avisan con la regla, el archivo y la línea, sin el valor, y dejan seguir, con un modo estricto opcional por repositorio que sí bloquea; sin escáner disponible se avisa y se sigue, ya no se falla cerrado; el único bloqueo por omisión es el *push* de un agente que lleve un secreto; `/git:init` pregunta si instala el *hook* y si activa el modo estricto; `{ENV_PREFIX}SECRET_SCAN=off` en el entorno apaga la revisión, sin que un agente pueda apagarla escribiendo la variable en su propio comando; se conservan el escáner fijado, las excepciones solo firmadas y vigentes y los reportes sin el valor; apuntar al nombre nuevo las cuatro filas de parámetros (`{GITLEAKS_VERSION}`, `{GITLEAKS_IMAGE}`, `{SECRET_EXCEPTIONS}` y `{EXCEPTIONS_TZ}`) de `design.md` del *change* `bootstrap-skill-marketplace`, y actualizar en `marketplace/README.md` el árbol, el párrafo de «Mantenimiento» y la fecha de «Última modificación»
- fix: corregir en el *change* `block-secrets-before-push` (`marketplace/openspec/changes/block-secrets-before-push/specs/plugin-git/spec.md` y `tasks.md`) el requisito «Exclusions only from signed exceptions», que decía que una exclusión registrada para un *commit* también aplicaba a los cambios preparados, lo cual contradice cómo gitleaks identifica un hallazgo antes del *commit*: ahora una huella corta (archivo, regla, línea) aplica a los cambios preparados y al historial, y una larga (*commit*, archivo, regla, línea) solo a ese *commit*; además el vencimiento de cada excepción se lee de un marcador fijo, nunca de texto libre, y una excepción sin marcador no aplica; agregar los escenarios «Long fingerprint on a staged finding» y «Expiry without its marker» y ajustar la tarea 1.3
- docs: agregar el *change* `add-ephemeral-range-to-provision` (`marketplace/openspec/changes/add-ephemeral-range-to-provision/`: `.openspec.yaml`, `proposal.md`, `tasks.md` y el delta `specs/plugin-provision/spec.md`, con un requisito agregado y dos modificados: el *plugin* `provision` acepta un rango efímero opcional, compartido por todos los tipos de máquina, para máquinas de prueba desechables; el escaneo lista las que siguen vivas en él, el formulario lo ofrece después del rango propio sin preseleccionarlo, y el plan y la entrega avisan cómo destruir la máquina con su estado); agregar a la tabla de parámetros de `design.md` del *change* `bootstrap-skill-marketplace` `{EPHEMERAL_RANGE}`, y en `marketplace/README.md` el *change* en el árbol, su mención en el párrafo de «Mantenimiento» (ahora «Hoy hay tres») y la fecha de «Última modificación»; es solo una propuesta y la *spec* principal no cambia
- docs: agregar el *change* `block-secrets-before-push` (`marketplace/openspec/changes/block-secrets-before-push/`: `.openspec.yaml`, `proposal.md`, `tasks.md` y el delta `specs/plugin-git/spec.md`, con cinco requisitos agregados y uno modificado: el *plugin* `git` escanea con gitleaks, en la versión que fija la instancia, los cambios preparados antes del *commit* y los *commits* que un *push* enviaría, bloquea un secreto sin mostrar su valor, falla cerrado si no hay escáner, instala un *hook* `pre-push` desde `/git:init` sin reemplazar *hooks* ajenos y solo acepta exclusiones de excepciones firmadas y vigentes, ignorando los comentarios `gitleaks:allow`); agregar a la tabla de parámetros de `design.md` del *change* `bootstrap-skill-marketplace` `{GITLEAKS_VERSION}`, `{GITLEAKS_IMAGE}`, `{SECRET_EXCEPTIONS}` y `{EXCEPTIONS_TZ}`, y en `marketplace/README.md` el *change* en el árbol, su mención en el párrafo de «Mantenimiento» (ahora «Hoy hay dos») y la fecha de «Última modificación»; es solo una propuesta y la *spec* principal no cambia
- docs: archivar el *change* `support-cluster-nodes-in-provision`, ya probado en uso real por una instancia con una máquina real en un nodo distinto al de la plantilla: marcar sus dos últimas tareas (4.1 y 4.3) en `tasks.md` y moverlo de `marketplace/openspec/changes/support-cluster-nodes-in-provision/` a `marketplace/openspec/changes/archive/2026-12-12-support-cluster-nodes-in-provision/`; pasar sus cinco requisitos modificados y el requisito nuevo «Free addresses from the infrastructure repository» a la *spec* principal `marketplace/openspec/specs/plugin-provision/spec.md` (que queda con 13 requisitos) y, con el mismo texto, al delta `marketplace/openspec/changes/bootstrap-skill-marketplace/specs/plugin-provision/spec.md`; en `design.md` del *change* `bootstrap-skill-marketplace`, quitar de las filas de `{HYPERVISOR}` y `{GUEST_ID_PATTERN}` la mención de «propuesto» y anotar el valor de la instancia de referencia (un clúster compartido; prefijo de serie reservada más el octeto en tres dígitos), y en `marketplace/README.md` el *change* bajo `archive/` en el árbol, `plugin-provision` con 13 requisitos en la tabla, el párrafo de «Mantenimiento» (ahora «Hoy hay uno», con dos *changes* que ya completaron el ciclo) y la fecha de «Última modificación»
- docs: archivar el *change* `ledger-sees-worktrees-and-variables`, ya probado en uso real por una instancia: marcar su última tarea (3.3) en `tasks.md` y moverlo de `marketplace/openspec/changes/ledger-sees-worktrees-and-variables/` a `marketplace/openspec/changes/archive/2026-12-12-ledger-sees-worktrees-and-variables/`; pasar sus dos requisitos modificados, «Per-session edit ledger» y «Foreign lines never reach a commit» (con cuatro escenarios nuevos), a la *spec* principal `marketplace/openspec/specs/plugin-git/spec.md` y, con el mismo texto, al delta `marketplace/openspec/changes/bootstrap-skill-marketplace/specs/plugin-git/spec.md` (`plugin-git` sigue con 43 requisitos), y en `marketplace/README.md` el *change* bajo `archive/` en el árbol, el párrafo de «Mantenimiento» (ahora «Hoy hay dos», con este como el primero que completó el ciclo) y la fecha de «Última modificación»
- docs: agregar el *change* `define-git-plugin-stable-release` (`marketplace/openspec/changes/define-git-plugin-stable-release/`: `.openspec.yaml`, `proposal.md`, `tasks.md` y el delta `specs/plugin-git/spec.md`, con cinco requisitos agregados que fijan los criterios para publicar la versión 1.0.0 del *plugin* `git`: puerta de versión estable con evidencia por criterio, interfaz documentada de los *scripts* con sus códigos de salida, pruebas para cada código de salida y cada caso del registro de ediciones, ensayos de punta a punta antes de la 1.0.0 y política de obsolescencia desde la 1.0.0), y en `marketplace/README.md` el *change* en el árbol, su mención en el párrafo de «Mantenimiento» (ahora «Hoy hay tres») y la fecha de «Última modificación»; es solo una propuesta y la *spec* principal no cambia
- docs: marcar como hecha en `tasks.md` del *change* `ledger-sees-worktrees-and-variables` (`marketplace/openspec/changes/ledger-sees-worktrees-and-variables/tasks.md`) la tarea 1.4 (registrar el archivo que escribe el mismo comando que crea su *worktree*), porque una instancia ya la construyó y publicó; queda pendiente solo la 3.3 (pasar los requisitos a la *spec* principal y archivar el *change*)
- docs: marcar como hechas en `tasks.md` del *change* `ledger-sees-worktrees-and-variables` (`marketplace/openspec/changes/ledger-sees-worktrees-and-variables/tasks.md`) ocho tareas (1.1 a 1.3, 2.1 a 2.3, 3.1 y 3.2), porque una instancia ya construyó y publicó la corrección del registro de ediciones del *plugin* `git`, y agregar la tarea 1.4 (registrar el archivo que escribe el mismo comando que crea su *worktree*), pendiente; agregar al delta `specs/plugin-git/spec.md` el escenario «Worktree created and written by one command» en el requisito del registro de ediciones por sesión (un mismo comando crea el *worktree* y escribe en él); quedan pendientes la 1.4 y la 3.3 (pasar los requisitos a la *spec* principal y archivar el *change*)
- docs: marcar como hechas en `tasks.md` del *change* `support-cluster-nodes-in-provision` (`marketplace/openspec/changes/support-cluster-nodes-in-provision/tasks.md`) once tareas (1.1 y 1.2, 2.1 a 2.4, 3.1 a 3.4 y 4.2), porque una instancia ya construyó y publicó el soporte de nodos de clúster del *plugin* `provision`; quedan pendientes la 4.1 (escanear y planear una máquina real en un nodo distinto al de la plantilla) y la 4.3 (pasar los requisitos a la *spec* principal y archivar el *change*)
- docs: agregar el *change* `ledger-sees-worktrees-and-variables` (`marketplace/openspec/changes/ledger-sees-worktrees-and-variables/`: `.openspec.yaml`, `proposal.md`, `tasks.md` y el delta `specs/plugin-git/spec.md`, con dos requisitos modificados: el registro de ediciones por sesión vigila todos los *worktrees* de un repositorio y resuelve las rutas guardadas en variables del mismo comando, y la revisión de líneas ajenas distingue un archivo ajeno de uno que ningún registro vio, que sigue bloqueando el *commit* hasta que el usuario lo confirme), y en `marketplace/README.md` el *change* en el árbol, su mención en el párrafo de «Mantenimiento» y la fecha de «Última modificación»; la *spec* principal no cambia
- docs: agregar el *change* `support-cluster-nodes-in-provision` (`marketplace/openspec/changes/support-cluster-nodes-in-provision/`: `.openspec.yaml`, `proposal.md`, `tasks.md` y el delta `specs/plugin-provision/spec.md`, con cinco requisitos modificados y uno agregado) para que el *plugin* `provision` trabaje con los nodos de un clúster compartido además de *hosts* independientes; agregar a la tabla de parámetros de `design.md` del *change* `bootstrap-skill-marketplace` `{GUEST_ID_PATTERN}` (nuevo) y la ampliación de `{HYPERVISOR}`, y en `marketplace/README.md` el *change* en el árbol, el párrafo de «Mantenimiento» que explica que queda propuesto y sin archivar hasta que una instancia lo pruebe y la fecha de «Última modificación»; la *spec* principal no cambia
- fix: entrecomillar en `marketplace/openspec/config.yaml` la primera regla de `rules.tasks`, porque el «: » de su texto la convertía en un mapa de YAML y OpenSpec ignoraba las reglas de *tasks*

## [2026-12-11] - Armar cada *marketplace* en su propio repositorio y ampliar la plantilla de instancia

- docs: ajustar en la capacidad `plugin-git` del *change* `bootstrap-skill-marketplace` y de las *specs* canónicas (`marketplace/openspec/changes/bootstrap-skill-marketplace/specs/plugin-git/spec.md` y `marketplace/openspec/specs/plugin-git/spec.md`) el requisito «Foreign lines never reach a commit», cuyo escenario «A file the session never touched» se divide en «A foreign file in the planned commit» (`/git:commit` pregunta al usuario antes de sacar del índice un archivo con líneas ajenas que forma parte del *commit* planeado) y «A foreign file outside the plan» (solo retira por su cuenta el que quedó fuera del plan), y el requisito «Optional orchestrator approval», cuyo *commit gate* acepta una lista de sesiones orquestadoras, usa la primera a la que puede escribir desde su máquina y, con el escenario «Orchestrator on another machine», se detiene y pide al usuario relevar la solicitud si ninguna está al alcance; el conteo de requisitos de `plugin-git` no cambia (43), todo tomado del *plugin* git 0.9.2 de la instancia de referencia
- docs: agregar a la capacidad `plugin-git` del *change* `bootstrap-skill-marketplace` y de las *specs* canónicas (`marketplace/openspec/changes/bootstrap-skill-marketplace/specs/plugin-git/spec.md` y `marketplace/openspec/specs/plugin-git/spec.md`) el requisito «Old plugin copies are flagged» (cada *script* de entrada del *plugin* avisa una vez por `stderr`, sin detenerse, cuando corre desde una copia en caché que no es la instalada, y las *skills* llaman a los *scripts* solo por las rutas cargadas en el turno actual), con sus escenarios, el escenario «Part of the session's own change» en «Foreign lines never reach a commit» (la revisión acepta la parte preparada de un cambio contiguo de la sesión) y el escenario «Shell command naming another repository» en «Per-session edit ledger»; agregar la tarea 4.9c de `tasks.md` (`scripts/plugin_version.py`) y subir de 42 a 43 el conteo de requisitos de `plugin-git` en `marketplace/README.md`, con la mención del aviso de copias viejas en la fila de `plugin-git`, todo tomado del *plugin* git 0.9.1 de la instancia de referencia
- docs: agregar a la capacidad `plugin-git` del *change* `bootstrap-skill-marketplace` y de las *specs* canónicas (`marketplace/openspec/changes/bootstrap-skill-marketplace/specs/plugin-git/spec.md` y `marketplace/openspec/specs/plugin-git/spec.md`) tres requisitos tomados del *plugin* git 0.9.0 de la instancia de referencia: «Per-session edit ledger» (registro privado por sesión de lo que cada una editó, con *hooks* que nunca bloquean una herramienta), «Foreign lines never reach a commit» (`/git:commit` no deja pasar *hunks* de otra sesión ni archivos que la sesión no tocó) y «Optional orchestrator approval» (luz verde opcional de una sesión orquestadora, declarada en el `AGENTS.md`, antes de cada *commit*), con sus escenarios; agregar la tarea 4.9b de `tasks.md` (`scripts/commit_guard.py` con sus *hooks* y pruebas) y subir de 39 a 42 el conteo de requisitos de `plugin-git` en `marketplace/README.md`, con la mención de esas dos capacidades en la fila de `/git:commit`
- docs: alinear la capacidad `plugin-git` del *change* `bootstrap-skill-marketplace` y de las *specs* canónicas (`marketplace/openspec/changes/bootstrap-skill-marketplace/specs/plugin-git/spec.md` y `marketplace/openspec/specs/plugin-git/spec.md`) con la regla del origen: cuando un archivo mezcla grupos, la *skill* de CHANGELOG no se detiene ni pregunta, escribe una viñeta por grupo para su propio *commit* atómico y reporta qué *hunks* van con cada una (salvo que los argumentos pidan otra agrupación), y agregar el escenario «One file split across commits», en el que `/git:commit` prepara los *hunks* de cada grupo sin modo interactivo y detiene la serie completa al primer fallo, sin *push*
- feat: hacer que `/changelogger` (`.agents/skills/changelogger/SKILL.md`) y `cot/changelog.md` ya no se detengan a preguntar cuando un archivo mezcla grupos, sino que escriban una viñeta por grupo para su propio *commit* atómico y reporten qué *hunks* van con cada una (o sigan la agrupación que pidan los argumentos), y que `cot/committing.md` (versión 1.8) indique preparar esos *hunks* sin modo interactivo y detener la serie completa al primer fallo, sin *push*
- docs: aclarar que cada *marketplace* se arma en un repositorio nuevo y propio, nunca en `rules` ni en el repositorio de la instancia de referencia `k1`, con una nota inicial y la sección «Cómo armar un *marketplace* en su propio repositorio» en `marketplace/README.md` (con el conteo de `marketplace-repository` de 24 a 25 y la fecha de «Última modificación»), el paso 1 de `marketplace/kit/README.md`, un párrafo en `marketplace/openspec/config.yaml`, el *change* `bootstrap-skill-marketplace` (*proposal*, *design* con un nuevo *non-goal* y el paso 1 de la instancia nueva, el requisito «Dedicated marketplace repository» con sus dos escenarios en el delta y la tarea 2.0 para crear el repositorio, con la copia del kit como 2.1) y las *specs* canónicas de `marketplace/openspec/specs/`
- docs: agregar a las plantillas `marketplace/kit/templates/instance.corporate.json` y `instance.personal.json` las llaves `org_namespaces`, `forge_host` y `licence_footer_language`, explicarlas en el paso 2 de `marketplace/kit/README.md` y listarlas en la tarea 4.4 de `tasks.md` del *change* `bootstrap-skill-marketplace`

## [2026-12-08] - Exigir Python con parches, comprobar la llave SSH de `/git-init` y abrir *pull requests* con `/mr`

- docs: actualizar la fecha de «Última modificación» de `README.md` y `marketplace/README.md`, subir a 39 el conteo de requisitos de `plugin-git` en la tabla de `marketplace/README.md` con las capacidades nuevas de CHANGELOG y política de Git, y quitar de `design.md` del *change* `bootstrap-skill-marketplace` la nota de que `/git:changelogger` de `k1` usaba un nombre IANA para `{LOCAL_TZ}`
- feat: hacer que `/changelogger` y `cot/changelog.md` lean el diff completo de cada archivo y agrupen sus *hunks* antes de escribir (paso 5b), con una viñeta por cada grupo del *commit* y parada ante un archivo que mezcla grupos, que corrijan el título del día solo con la orden `retitular:` o `retitle:` (con su excepción en el criterio de aceptación del diff) y que no adviertan sobre ramas, *merge requests* o *push* que el `AGENTS.md` del repositorio ya resuelve, con tres antipatrones nuevos; extender esa política de Git a `/commit` (`.agents/skills/commit/SKILL.md`) y `cot/committing.md` (versión 1.7), y agregar los requisitos y escenarios equivalentes a `plugin-git` en el *change* y en las *specs* canónicas de `marketplace/openspec/`
- feat: abrir con `/mr` (`.agents/skills/mr/SKILL.md`) también *pull requests* en GitHub con `gh` (siempre con `--repo` derivado de `origin`, para que en un *fork* no caigan en el repositorio de origen), aceptar revisores como argumento `@revisor`, y tomarlos en orden de los argumentos, del `AGENTS.md` o `CODEOWNERS` del repositorio, de `MR_CONTEXTS` o preguntando, sin adivinarlos nunca; actualizar su descripción en `AGENTS.md` y `README.md`
- feat: comprobar en `scripts/git-init-context.sh` que la llave SSH, ofrecida sola a la forja del remoto (`ssh -T` sin `~/.ssh/config` ni agente, con el usuario, el *host* y el puerto de la URL), autentica con la cuenta del contexto y que `git ls-remote origin HEAD` responde, con salida de código 3 si falla, el aviso `Advice:` para llaves que no son ed25519 y la opción `--new-key` que crea una llave ed25519 sin sobrescribir ninguna y muestra solo la llave pública; reflejarlo en `/git-init`, `cot/git_init.md`, `rulesets/GIT.md`, `AGENTS.md` y `README.md`
- feat: agregar `scripts/python_check.py` (con una copia idéntica en `scripts/atlassian/`, que se sincroniza por separado), que sale con código 10 y un mensaje con la solución si el intérprete es de una rama sin soporte o de un parche anterior al mínimo (`RULES_ALLOW_PYTHON=1` como excepción registrada), importarlo desde `adf_lib.py`, `find_marked_comment.py`, `commit_trailer.py`, `graph_auth.py` y `sync_secrets.py`, ejecutarlo desde `scripts/atlassian/confluence-lib.sh`, comparar las copias (y la del kit de `marketplace/`) en `.github/workflows/ci.yaml` y documentar en `AGENTS.md` y `README.md` que el Python de macOS (3.9) no tiene soporte

## [2026-11-30] - Cerrar pendientes de la especificación del *marketplace* y de los *scripts*

- docs: documentar en `AGENTS.md` que las *skills* remiten a su CoT y *ruleset* pero repiten a propósito sus puertas críticas (`commit`, `changelogger`, `styling` y `mail`), que un cambio en esos flujos va en el mismo *commit* en la *skill*, el CoT y el *ruleset*, y que estas *skills* son el origen del *plugin* `git` de `marketplace/`; actualizar la fecha de «Última modificación» de `README.md`, `docs/SYNC.md` y `marketplace/README.md` y el conteo de requisitos de `marketplace-repository` en `marketplace/README.md`
- docs: agregar al *change* `bootstrap-skill-marketplace` y a las *specs* canónicas de `marketplace/openspec/specs/` el retiro de *skills* y *plugins* con aviso previo de una versión MINOR, el servidor de forja con otro puerto o usuario SSH, la sesión con transcripción en dos rutas y `/git:pr-check` (verificación de *pull requests* también en CI desde una versión fijada del *marketplace*), con la tarea 4.12b, la licencia del origen en `tasks.md` y `pr-check` como `/git:pr-check` en `design.md`
- chore: subir `markdownlint-cli2` de 0.23.3 a 0.24.2 en `package.json` y `package-lock.json`
- ci: agregar a `.github/workflows/ci.yaml` el trabajo `powershell`, que analiza la sintaxis de cada *script* `.ps1` de `scripts/` para que `sync_global.ps1` no se rompa sin que nadie lo note
- fix: ejecutar `scripts/sync_secrets.py` desde `scripts/sync_global.ps1` cuando existen `~/rules/.env` y `~/.secrets.yaml`, en paridad con `sync_global.sh`, sin imprimir valores y avisando si falta Python o si el espejo falla
- fix: hacer que `scripts/commit_trailer.py` lea la transcripción más reciente de la sesión de Claude Code cuando el repositorio se abrió por dos rutas (un enlace simbólico y su destino) y hay una transcripción del mismo identificador en cada carpeta de proyecto, en lugar de fallar
- fix: corregir en `rulesets/KUBE.md`, `cot/kube.md`, `/kube`, `/kubetbs` y la tabla de llaves SSH de `README.md` que `kone` no es una llave obsoleta sino la de parte de la infraestructura propia, y que la llave de cada servidor está en `~/.ssh/config`
- refactor: pasar a inglés internacional (UK) el texto de `/mr` (`.agents/skills/mr/SKILL.md`) y `/release` (`.agents/skills/release/SKILL.md`), incluida su descripción, sin cambiar sus pasos

## [2026-11-27] - Especificar un *marketplace* genérico de *plugins* para Claude Code

- docs: actualizar en `README.md` (filas de licenciamiento y de `/licensing`, `aws-naming` con «carpeta», `quick_bkp.sh` y `backup_file.sh` con «carpeta» y la orden `date` con `%-d`), `PHILOSOPHY.md`, `docs/SYNC.md`, `marketplace/README.md` y `rulesets/LINGUISTICS.md` la fecha de «Última modificación», y en `AGENTS.md` la línea de `rulesets/LICENSING.md` del árbol y las pruebas de `scripts/tests/check-pr.test.sh` y `scripts/check-marketplace.sh`
- chore: ignorar en `.gitignore` los archivos `.env_*` y `*.bkp` (las copias de `scripts/quick_bkp.sh` pueden contener secretos) e ignorar en `.markdownlinkcheck.json` los marcadores de plantilla con llaves, como `{HEDGEDOC_SIGNATURE_URL}`
- refactor: homologar la redacción de los CoT, *rulesets*, *skills* y plantillas (`cot/_template.md`, `cot/aws_naming.md`, `cot/backup.md`, `cot/lint.md`, `cot/latex.md`, `cot/release.md`, `rulesets/BACKUPS.md`, `rulesets/KUBE.md`, `rulesets/LATEX.md`, `rulesets/VAULT.md`, `rulesets/GLOSSARY.md`, `.agents/skills/kube/SKILL.md` y `rulesets/LINGUISTICS.md`): «carpeta» en lugar de «directorio», «URL suelta», «solo» sin tilde, «Argo CD» con su grafía oficial, tablas sin emojis, comentarios de los comandos en inglés y la regla de que los mensajes que imprimen los *scripts* van en inglés internacional (UK); agregar a `cot/latex.md` y `rulesets/LATEX.md` la instalación en macOS con `tlmgr`, a `rulesets/BACKUPS.md` el respaldo rápido con `quick_bkp.sh` y la estructura de carpetas de respaldos y a `rulesets/KUBE.md` la nota de que los `NodePort` se consultan por clúster
- fix: corregir en `rulesets/PR_CHECK.md` los ejemplos de CI (`actions/checkout@v7` y `actions/setup-node@v7`, y una etiqueta o un SHA en lugar de `main` en `ref`) y el *badge* de CI de `rulesets/STYLING.md` y de las plantillas de *README* (`.yaml` en lugar de `.yml`, según la regla de extensiones)
- fix: indicar en `/mail` (`.agents/skills/mail/SKILL.md`) que el modo `owa` sirve en cualquier sistema operativo y no solo en Linux, y sustituir los nombres de servicios reales de los ejemplos por `<service-name>`
- fix: endurecer `/ssh-import` (`.agents/skills/ssh-import/SKILL.md`): descargar las llaves con `curl -fsS` a un archivo temporal, comprobar que son llaves SSH antes de agregarlas a `authorized_keys` para que una página de error nunca llegue ahí, contar todas las llaves y advertir que se importan todas las llaves públicas de la cuenta de GitHub
- feat: reescribir `cot/github_metadata.md` (versión 2.0) con `gh api` y `gh repo edit` en lugar de `curl` con `gh auth token`, para que el *token* no se imprima ni se pase por la línea de comandos, pedir al usuario que ejecute `gh auth login` por su cuenta y bloquear en la protección de `main` los *force push* y el borrado de la rama
- feat: tomar en `/changelogger` (`.agents/skills/changelogger/SKILL.md` y `cot/changelog.md`) y en `rulesets/COMMITTING.md` el cambio en un CoT o en una *skill* como nunca `docs:` (`feat:` para comportamiento nuevo, `fix:` para una corrección y `refactor:` para un reacomodo), y precisar en el refuerzo local que `.githooks/pre-commit` también deja pasar un `CHANGELOG.md` nuevo sin versionar
- feat: licenciar según el contexto en `/licensing`, `rulesets/LICENSING.md`, `cot/licensing.md`, `rulesets/GLOSSARY.md` y las plantillas de *README*: en los proyectos laborales el titular de la licencia MIT es `{EMPLEADOR}` (la empresa para la que se hizo el trabajo) y no la persona, y en los personales se conserva la licencia que ya tiene el repositorio (GPLv3 de forma predeterminada o MIT si así se pide) con su pie de página propio; sin indicadores o con indicadores contradictorios se detiene y pregunta
- fix: sustituir en `/styling` (`.agents/skills/styling/SKILL.md`), `rulesets/STYLING.md` y `templates/hedgedoc.md` las URL reales de los logotipos y de la firma de la instancia interna de HedgeDoc por los marcadores `{HEDGEDOC_LOGO_LIGHT_URL}`, `{HEDGEDOC_LOGO_DARK_URL}` y `{HEDGEDOC_SIGNATURE_URL}`, que se llenan con las variables `STYLING_HEDGEDOC_*` del `.env` no versionado, porque el repositorio es público
- refactor: leer en `scripts/graph_auth.py` el identificador de cliente y de inquilino de Microsoft Graph de `GRAPH_CLIENT_ID` y `GRAPH_TENANT_ID` en `~/rules/.env`, con `~/.secrets.yaml` (clave `GRAPH_API`) como respaldo, y actualizar `docs/MAIL.md` (los pasos de Microsoft Entra bajan a nivel 4) y `.env.example` (variables `GRAPH_*` y `STYLING_HEDGEDOC_*`)
- feat: agregar `scripts/sync_secrets.py`, que refleja las variables de `~/rules/.env` en la sección `RULES_ENV` de `~/.secrets.yaml` entre marcadores, sin tocar el resto del archivo, sin imprimir valores y con permisos 600 (`--check` informa si el espejo está desactualizado), y ejecutarlo desde `scripts/sync_global.sh` cuando existen ambos archivos, con la explicación en `docs/SYNC.md`
- docs: actualizar en `README.md` la descripción de `marketplace/` (kit de arranque en `marketplace/kit/` y licencia MIT de toda la carpeta), la fecha de «Última modificación» y «Herramientas y scripts» con `scripts/check-marketplace.sh`, y en `AGENTS.md` la línea de `marketplace/` del árbol de directorios
- ci: agregar a `.github/workflows/ci.yaml` el trabajo `marketplace`, que instala las dependencias de npm y ejecuta `bash scripts/check-marketplace.sh` para validar las *specs*, su sincronía con el *change* y el kit en cada cambio
- feat: agregar `scripts/check-marketplace.sh`, que valida `marketplace/` con `openspec validate --all --strict`, comprueba que las *specs* principales sean iguales al resultado de archivar el *change* en una copia temporal, que las copias de `python_check.py` del kit sean idénticas, que sus JSON sean válidos y que pasen sus pruebas, y fijar `@fission-ai/openspec` 1.16.1 en `package.json` y `package-lock.json`
- docs: actualizar el *change* `bootstrap-skill-marketplace` (*proposal*, *design*, *tasks* y los deltas) y las *specs* canónicas de `marketplace/openspec/specs/` con `{ORIGIN_REF}` (etiqueta del repositorio público de la que parte cada instancia), las tareas de copia del kit (2.0), `{LICENCES}` en lugar de `{LICENCE}` con la licencia única del modo `corporate` y la elegida por repositorio del modo `personal`, los requisitos nuevos (archivo de mensaje por sesión como `<tmp>/<herramienta>-<sesión>-commit.txt` con `mktemp` fuera de una sesión de agente, `/git:commit` sin `context: fork`, referencias con `${CLAUDE_PLUGIN_ROOT}`, llave de solo lectura con alias SSH, `plugin update` solo tras instalar y Python del sistema en macOS) y los escenarios de correo según el modo; sincronizar `marketplace/README.md` con el uso del kit y la verificación única
- feat: agregar `marketplace/kit/`, un kit de arranque copiable que pasa `claude plugin validate`: `skeleton/` (catálogo `.claude-plugin/marketplace.json`, *plugin* de ejemplo con las *skills* `hello` en línea y `report` con *fork*, `scripts/python_check.py` con pruebas, `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, `RELEASING.md` y `README.md`), `templates/` (`instance.corporate.json`, `instance.personal.json` y los encabezados de CHANGELOG `multinational` y `regional`) y `ci/` (GitHub Actions y GitLab CI)
- docs: declarar bajo licencia MIT toda la carpeta `marketplace/` con el nuevo `marketplace/LICENSE` y una sección en `NOTICE` (español e inglés) que la excluye de la GPLv3, para que cualquier organización, también una laboral que licencia bajo MIT, la copie sin heredar el *copyleft*
- chore: quitar de `.env.example` las variables `JIRA_BASE_DEV` y `JIRA_BASE_OPS`, que ningún *script* usa (solo `CONFLUENCE_BASE` lo exige `confluence-lib.sh`)
- ci: agregar a `.github/workflows/ci.yaml` el trabajo `tests`, que ejecuta `bash scripts/tests/check-pr.test.sh` para que la suite de pruebas de `scripts/check-pr.sh` corra en cada cambio
- docs: sustituir el archivo fijo `/tmp/commit-msg.txt` por el archivo de mensaje propio de cada sesión (`$MSG`, con `python3 ~/rules/scripts/commit_trailer.py --message-file` y `mktemp` como respaldo fuera de una sesión de agente) en `/commit` (`.agents/skills/commit/SKILL.md`), `cot/committing.md`, `cot/git_init.md`, `rulesets/COMMITTING.md`, `rulesets/GIT.md`, `AGENTS.md` y `README.md`, con el borrado del archivo tras el *push* y un antipatrón nuevo contra el archivo fijo compartido, para que dos sesiones que hacen *commit* en paralelo no se pisen el mensaje
- feat: agregar a `scripts/commit_trailer.py` la opción `--message-file`, que imprime la ruta `<tmp>/<herramienta>-<id-de-sesión>-commit.txt` de la sesión activa de Claude Code, Codex, Copilot CLI o Antigravity CLI y falla si la sesión no tiene un identificador válido
- docs: agregar a la especificación del *marketplace* (`marketplace/README.md`, el *change* `bootstrap-skill-marketplace` y las *specs* canónicas de `marketplace/openspec/specs/`) los *gates* de la instancia `{PROJECT_MODE}` (`corporate` con `{COMPANY_FIELDS}`, `{EMAIL_DOMAINS}`, equipos y revisión cruzada, o `personal` con perfil plano) y `{FORMAT_MODE}` (`multinational` con fechas en UTC o `regional` con `{LOCAL_TZ}` y `{REGION_LANGUAGE}`), con `/git:changelog` y `/git:changelogger` como variantes de CHANGELOG, *commits* siempre en inglés UK, fechas para personas según el modo y marcas de tiempo de máquina en UTC, `{LOCAL_TZ}` como cadena POSIX (`CST6`, nunca un nombre IANA), firma de los contenidos salientes tomada del perfil, una llave válida por forja de cada repositorio objetivo en `/git:init`, llaves SSH ed25519 recomendadas sin detener el flujo y licencia solo para repositorios de `{ORG_NAMESPACES}`; actualizar la fecha de «Última modificación» de `marketplace/README.md`
- docs: completar en `AGENTS.md` el árbol de directorios con `.githooks/`, `.github/` y `marketplace/`, y en `README.md` la lista de carpetas (`docs/`, `marketplace/` con su `README.md`, `.githooks/` y `.github/`), la fecha de «Última modificación» y la línea de sincronización, que ahora distingue `scripts/sync_global.sh` (macOS, Linux y WSL) de `scripts/sync_global.ps1` (Windows nativo)
- docs: actualizar la versión y `last_updated` en el *frontmatter* de `cot/committing.md` (1.6), `cot/context.md` (3.1), `cot/github_metadata.md`, `cot/release.md` y `cot/sdd_readiness.md` a la fecha de su último cambio, y la fecha de «Última modificación» de `rulesets/LINGUISTICS.md`
- fix: hacer que la validación de identidad del paso 0 de `cot/committing.md` no distinga mayúsculas (`grep -iE`), porque `git config --list` escribe las claves en minúsculas (`core.sshcommand`) y el filtro anterior no encontraba `core.sshCommand`
- docs: agregar las ocho *specs* canónicas de `marketplace/openspec/specs/` (`marketplace-repository`, `cross-cutting-rules`, `plugin-git`, `plugin-ai`, `plugin-sdd`, `plugin-llm`, `plugin-security` y `plugin-provision`), resultado de archivar el *change* `bootstrap-skill-marketplace`, que no se archiva porque es la plantilla de cada instancia, y `marketplace/README.md` en español mexicano; los valores propios de cada organización son parámetros entre llaves y el repositorio no lleva direcciones, máquinas ni rutas de secretos internas porque es público
- feat: agregar `marketplace/`, un proyecto de OpenSpec que especifica desde cero un *marketplace* de *plugins* y *skills* de Claude Code para cualquier organización, con el *change* `bootstrap-skill-marketplace` (`marketplace/openspec/changes/bootstrap-skill-marketplace/`: *proposal*, *design*, *tasks*, `.openspec.yaml` y los deltas por capacidad), `marketplace/openspec/config.yaml`, `marketplace/openspec/.markdownlint.yaml` y `marketplace/openspec/changes/archive/.gitkeep`

## [2026-11-16] - Calcular la hora CST con una zona fija que funcione en Git Bash

- fix: reemplazar `TZ=America/Mexico_City` por `TZ=CST6` en las reglas, los *skills*, los procedimientos de `cot/`, los *scripts* (`check-pr.sh`, `cst_date.sh` y los de respaldo) y el flujo de Warp, porque Git Bash en Windows no trae la base de zonas horarias, no reconoce el nombre y calcula en UTC sin avisar, de modo que de 18:00 a 23:59 `/changelogger` fechaba el bloque con el día siguiente; explicarlo en «Fechas y horas» de `rulesets/LINGUISTICS.md` y en el paso 1 de `cot/changelog.md`

## [2026-11-07] - Reemplazar el enlace simbólico de `CLAUDE.md` y sincronizar en Windows

- docs: documentar en `README.md` (sección «Instalar o actualizar (Windows nativo)»), `AGENTS.md` y `docs/SYNC.md` el uso de `scripts/sync_global.ps1` en Windows nativo en lugar de `sync_global.sh` (desde PowerShell `bash` abre WSL y en Git Bash `ln -s` copia), con la tabla de diferencias entre ambos *scripts*, y precisar que Python en Windows se instala desde python.org y no desde la Microsoft Store ni con winget, con la verificación de `python3 --version` contra el alias de la Store
- chore: agregar `.gitattributes` que fuerza finales de línea LF en `*.sh`, `*.py` y `.githooks/*` sin importar `core.autocrlf`, porque con CRLF los *scripts* fallan en WSL, Linux y macOS (`$'\r': command not found`)
- docs: precisar en `/context` (`.agents/skills/context/SKILL.md`) y `cot/context.md` que, cuando `CLAUDE.md` solo importa `AGENTS.md` con `@AGENTS.md`, se lee únicamente `AGENTS.md`, igual que cuando es un enlace simbólico
- fix: convertir `CLAUDE.md` de enlace simbólico a archivo regular que importa `AGENTS.md` con `@AGENTS.md`, porque en Windows Git lo extrae como un archivo de texto con solo el nombre del destino si no están activos el modo desarrollador y `core.symlinks`, y explicarlo en la sección «Claude Code specifics» de `AGENTS.md`
- feat: agregar `scripts/sync_global.ps1`, contraparte de `scripts/sync_global.sh` para Windows nativo (PowerShell 7 o Windows PowerShell 5.1): espeja los *skills* en `~/.agents/skills` con poda, enlaza `~/.claude/commands/<nombre>.md` (con copia registrada en `.rules-managed-commands` si Windows rechaza el enlace simbólico), enlaza los *skills* en Antigravity CLI (enlace simbólico o unión), instala los flujos de Warp y copia `cot/`, `rulesets/`, `templates/`, `scripts/atlassian/` y el `.env` a `~/rules`, con las mismas listas administradas que la versión de *shell*

## [2026-10-26] - Hacer determinista e idempotente `/changelogger`

- fix: detectar en la puerta del CHANGELOG de `/commit` (`.agents/skills/commit/SKILL.md`, `cot/committing.md` y `rulesets/COMMITTING.md`) y en `.githooks/pre-commit` un `CHANGELOG.md` nuevo sin versionar (primer *commit* de un repositorio nuevo), que `git diff` no ve, con una tercera comprobación `git ls-files --others --exclude-standard -- CHANGELOG.md`
- feat: agregar a `/changelogger` (`.agents/skills/changelogger/SKILL.md`) y `cot/changelog.md` el paso 0d, que elige el modo de forma determinística (creación si `CHANGELOG.md` no existe, normalización si no está versionado ni es canónico, inserción incremental si es canónico y detención con reporte si está versionado y no es canónico), la excepción del paso 0b cuando el archivo no existe, el criterio de aceptación de la normalización, la regla de idempotencia (no duplicar viñetas del mismo cambio en el bloque del día) y dos antipatrones nuevos; renumerar los pasos del *skill*

## [2026-10-18] - Crear `/pr-check` para verificar *pull requests*

- docs: actualizar en `README.md` el *badge* de CoTs de 23 a 24
- fix: dejar de rechazar en `scripts/check-pr.sh` (G5) los mensajes de *commit* que hablan del mantenimiento del CHANGELOG como tema («changelog upkeep», «changelog maintenance»): `CHANGELOG_UPKEEP_RE` conserva solo «changelog entry», «bullet» y «update» como frases de reporte; documentarlo en la regla G5 de `rulesets/PR_CHECK.md` y cubrirlo con una prueba de descripción de la regla en `scripts/tests/check-pr.test.sh`
- fix: agregar título a los seis encabezados de fecha de `CHANGELOG.md` que no lo tenían (2026-04-18, 2026-03-27, 2026-02-26, 2026-01-23, 2025-12-29 y 2025-10-15), a partir de sus viñetas
- fix: unificar en `CHANGELOG.md` los dos bloques con fecha 2026-03-23 en uno solo con título (el primero no tenía) y quitar las 45 líneas en blanco entre viñetas de un mismo bloque, defectos previos que reportó `/pr-check`
- fix: ignorar en `scripts/check-pr.sh` (G5) el texto citado entre comillas dobles, comillas invertidas o comillas angulares al buscar frases de mantenimiento del CHANGELOG en los mensajes de *commit* (`strip_quoted`), porque así se citan las frases de las que habla un mensaje; las comillas simples no se ignoran por ser también apóstrofos; documentarlo en los límites de G5 de `rulesets/PR_CHECK.md` y cubrirlo con una prueba de frase citada en `scripts/tests/check-pr.test.sh`
- fix: distinguir en `scripts/check-pr.sh` (G10) los defectos del CHANGELOG que ya existían en la rama base de los que introduce el *pull request*: fechas duplicadas, fechas fuera de orden y líneas en blanco entre viñetas de un mismo bloque solo advierten (`WARN`) si ya estaban en la base y fallan únicamente si el PR los agrega; documentarlo en `rulesets/PR_CHECK.md` y cubrirlo con nuevas pruebas en `scripts/tests/check-pr.test.sh` (base con defectos previos, fecha duplicada nueva y línea en blanco nueva)
- fix: afinar en `scripts/check-pr.sh` la puerta G5 para que rechace solo los mensajes de *commit* que reportan el mantenimiento del CHANGELOG («update the CHANGELOG», «CHANGELOG entry», «add … to the changelog») y permita nombrar el CHANGELOG o `/changelogger`, porque un *commit* que documenta o implementa las comprobaciones tiene que hablar de ello; actualizar la regla G5 y sus límites en `rulesets/PR_CHECK.md` y agregar pruebas de mención legítima y de mantenimiento en `scripts/tests/check-pr.test.sh`
- docs: documentar el *skill* `/pr-check` y su CoT `cot/pr_check.md` en `AGENTS.md` (lista de *skills* a 19, CoT clave y regla de ejecutarlo antes de abrir un *pull request*) y en `README.md` (*badges* de *skills* a 19 y *rulesets* a 20, diagrama de uso diario, lista de *rulesets*, lista de `.agents/skills/`, «Herramientas y scripts» y CoT rápidos a 25 archivos)
- feat: crear el *skill* `/pr-check [rama-base]` (`.agents/skills/pr-check/SKILL.md`), su CoT `cot/pr_check.md`, las reglas `rulesets/PR_CHECK.md` y el *script* `scripts/check-pr.sh` (configurable por proyecto con `.github/pr-check.conf` y con pruebas en `scripts/tests/check-pr.test.sh`) para verificar que un *pull request* cumple las convenciones de `/commit` y `/changelogger` (Conventional Commits en inglés, *trailer* `Co-Authored-By`, *commits* atómicos, reglas del CHANGELOG, archivos ajenos, plantilla del PR y OpenSpec) e informar qué lo haría rechazar

## [2026-10-17] - Crear `/hedgedoc-commit` para contribuir a HedgeDoc

- docs: documentar el *skill* `/hedgedoc-commit` en `AGENTS.md` (lista de *skills* a 18) y en la lista de `.agents/skills/` y el *badge* de *skills* de `README.md`, y remitir en `/commit` (`.agents/skills/commit/SKILL.md`) a `/hedgedoc-commit` para `hedgedoc/hedgedoc` y sus *forks*
- feat: crear el *skill* `/hedgedoc-commit` (`.agents/skills/hedgedoc-commit/SKILL.md`) para contribuir a `hedgedoc/hedgedoc`: firma DCO, estilo de mensajes del repositorio de origen, CHANGELOG por paquete solo para cambios visibles al usuario y sin *push* automático, en sustitución de `/commit` y `/changelogger` en ese repositorio

## [2026-10-15] - Hacer atómicos los *commits* y detectar la atribución con `commit_trailer.py`

- docs: corregir en `AGENTS.md` y `README.md` que Antigravity CLI (`agy`) no descubre las *skills* en `~/.agents/skills/` sino en `~/.gemini/antigravity-cli/skills/<nombre>/`, con la nueva nota de `sync_global.sh` y la fila de la tabla de invocación por herramienta, y actualizar el *badge* de *skills* a 17
- feat: enlazar en `scripts/sync_global.sh` cada *skill* instalado como carpeta en `~/.gemini/antigravity-cli/skills/<nombre>/` cuando Antigravity CLI está instalado, sin sobrescribir *skills* ajenos y con limpieza de enlaces colgantes, y documentarlo en `docs/SYNC.md` (tabla de destinos, diagrama de flujo, sección propia y árbol de carpetas)
- refactor: simplificar `scripts/commit_trailer.py` para Antigravity CLI: atribuir los cambios de modelo de los registros de CLI solo a la conversación activa (`antigravity_log_label`), quitar la opción `--model` y las variables `ANTIGRAVITY_MODEL` y `AGY_MODEL`, tomar `--effort` de `CLAUDE_EFFORT` solo en Claude Code y estrechar las excepciones de `sqlite3`
- docs: documentar el *skill* `/mr` en `AGENTS.md` (lista de *skills* a 17) y en la lista de `.agents/skills/` de `README.md`
- feat: crear el *skill* `/mr [rama-destino] [draft]` (`.agents/skills/mr/SKILL.md`) para abrir un *merge request* en GitLab desde la rama actual, con título y descripción derivados de los *commits* reales y el revisor tomado del contexto de empresa en `MR_CONTEXTS` del `.env` no versionado según el `origin`, y agregar el ejemplo con marcadores en `.env.example`
- docs: actualizar `README.md`: fecha de «Última modificación», *badge* de estado de CI (`ci.yaml`), enlace de CommonMark en `https`, *badge* de CoTs a 23 (sin contar `cot/_template.md`), Antigravity CLI (`agy`) entre las herramientas que descubren las *skills* directo en `~/.agents/skills/` y `scripts/commit_trailer.py` en «Herramientas y scripts»
- docs: documentar el soporte de Antigravity CLI (`agy`) en la tabla de invocación de *skills* y lista de `README.md`, en `AGENTS.md` (sección «Other coding agents» y regla de *trailers*), en `rulesets/COMMITTING.md` (tabla de herramientas y descripción del asistente) y en las instrucciones de `/commit` (`.agents/skills/commit/SKILL.md` y `cot/committing.md`)
- feat: agregar soporte para Antigravity CLI (`agy`) en `scripts/commit_trailer.py`: detección automática por variables de entorno (`ANTIGRAVITY_CONVERSATION_ID` y `ANTIGRAVITY_AGENT`), extracción de modelo y esfuerzo de razonamiento desde `transcript.jsonl` o registros de CLI, resolución del nombre de agente desde `conversation_summaries.db` o entorno, y opciones de anulación (`--tool antigravity|agy`, `--agent`, `--model`, `--effort`, `--conversation-id` y `--antigravity-dir`) con correo `noreply@antigravity.google`
- docs: documentar en `README.md` (nueva tabla «Invocación de *skills* por herramienta» y nota en la lista de `.agents/skills/`) y en `AGENTS.md` (sección «Other coding agents») cómo se descubren e invocan las *skills* en Claude Code, GitHub Copilot CLI (`/nombre`) y Codex (`$nombre`, que además lee `.agents/skills/` del repositorio), sin copia ni enlace adicional de `sync_global.sh` para Copilot y Codex
- docs: exigir en `/commit` (`.agents/skills/commit/SKILL.md`), `cot/committing.md` y `AGENTS.md` reescribir `/tmp/commit-msg.txt` completo para cada *commit*, porque persiste entre *commits* e invocaciones, y cotejar asunto y cuerpo con `git diff --cached --stat`; agregar «mensaje rancio» a los antipatrones prohibidos
- docs: ordenar en `/commit` (`.agents/skills/commit/SKILL.md`), `cot/committing.md` y `rulesets/COMMITTING.md` la serie de *commits* atómicos según las viñetas nuevas del día en `CHANGELOG.md`, de abajo hacia arriba (el primer *commit* corresponde a la viñeta nueva de más abajo y el último, que lleva `CHANGELOG.md`, a la de hasta arriba), para que el orden cronológico inverso del CHANGELOG coincida con el historial de git
- docs: precisar en `/changelogger` (`.agents/skills/changelogger/SKILL.md`) y `cot/changelog.md` que las viñetas de un bloque de fecha van en orden cronológico inverso (la más reciente hasta arriba) y que, cuando una corrida agrega varias, se ordenan según sus *commits* atómicos (la del último *commit* arriba y la del primero abajo del grupo nuevo), sin reordenar nunca viñetas existentes
- feat: agregar `scripts/commit_trailer.py`, que imprime el *trailer* `Co-Authored-By` del modelo de la sesión activa de Claude Code, Codex o GitHub Copilot CLI (detecta la herramienta por el entorno, con `--tool` para forzarla; lee solo la sesión en curso y falla en lugar de adivinar si el formato de la sesión cambia), con el formato común `[<Herramienta> ]<Modelo> (<esfuerzo>) <correo>`
- feat: cambiar `/commit` (`.agents/skills/commit/SKILL.md`), `cot/committing.md` y `rulesets/COMMITTING.md` a *commits* atómicos: analizar `git status`, separar los cambios por tipo lógico, preparar cada grupo con `git add -- <archivos>` (nunca `git add .` ni `git add -A` con cambios mezclados), reescribir `/tmp/commit-msg.txt` antes de cada *commit*, incluir `CHANGELOG.md` solo en el último y hacer un único *push* al final
- refactor: ejecutar `/commit` en línea en la sesión principal y no como subagente bifurcado, y quitar de su *frontmatter* `context`, `agent`, `model`, `background` y el argumento de modelo autor `/commit [modelo]`, para que el *trailer* acredite al modelo que hizo el trabajo y se resuelva con `scripts/commit_trailer.py` justo antes de cada *commit*, con respaldo en la atribución de la herramienta y omisión con aviso si no se puede verificar el modelo
- fix: permitir en `.githooks/pre-commit` que pasen la puerta del CHANGELOG los *commits* intermedios de una serie atómica cuando `CHANGELOG.md` aún tiene cambios pendientes, y actualizar el mensaje de rechazo
- docs: actualizar `AGENTS.md` (flujo de *commits* atómicos, construcción del *trailer* con `commit_trailer.py` y `/commit` en línea frente a `/changelogger` bifurcado) y la descripción de `/commit` en `README.md`

## [2026-10-14] - Añadir CI, *hooks* de git y endurecer *scripts* y reglas

- docs: corregir en `rulesets/LINGUISTICS.md` detalles de la revisión de Fabián Torres (negritas rotas en la regla de mayúsculas después de dos puntos, «Nicaragua», «usar mayúscula solo en la primera palabra», punto final de la regla general y quitar un comentario en broma) y agregar el calco «de manual» o «de libro de texto» → «elemental» o «básico», que él propuso
- docs: incorporar la revisión de Fabián Torres a `rulesets/LINGUISTICS.md` (calcos nuevos «direccionar», «app» y «chiche», «ya se la sabe», sección de mayúsculas reordenada, puntos finales y «más de 130 millones», y sin la regla repetida de «IA») y a `cot/linguistics.md` («sea el caso», «comenzar» en lugar de «iniciar» y listas cerradas sin puntos suspensivos)
- fix: mover a `CORPORATE_LOCATION` del `.env` no versionado la colonia de la ubicación laboral de `rulesets/CORPORATE.md`, que ahora indica solo «CDMX», y agregar la variable con un marcador en `.env.example`, porque el repositorio es público
- docs: actualizar en `rulesets/TEACHING.md` el resumen educativo para presentar el perfil como «Líder DevOps» en lugar de «Ingeniero DevOps»
- feat: agregar integración continua en `.github/workflows/ci.yaml` (*lint* de Markdown con `npm ci` y `npm run lint:md`, y ShellCheck) y `.github/workflows/links.yaml` (revisión semanal de ligas, lunes 06:00 CST, no bloqueante), además de `.github/dependabot.yaml` para dependencias de npm y GitHub Actions semanales y `.github/CODEOWNERS`
- feat: agregar los *hooks* de git `.githooks/pre-commit` (exige `CHANGELOG.md` en el *staging*, con salida de emergencia `SKIP_CHANGELOG_GATE=1`, y ejecuta *lint* sobre los `.md` en *staging*) y `.githooks/commit-msg` (valida el asunto con Conventional Commits y avisa si falta `Co-Authored-By`), activables con el nuevo *script* `npm run hooks:install`
- chore: agregar `SECURITY.md`, `.editorconfig` y `.markdownlint-cli2.yaml`; versionar `package-lock.json` y fijar `markdownlint-cli2` 0.23.3 y `markdown-link-check` 3.15.0; ignorar `.claude/` en `.gitignore`; desactivar MD060 en `.markdownlint.yaml` por chocar con el separador compacto de tablas del repositorio
- refactor: reescribir `scripts/sync_global.sh` con `set -Eeuo pipefail`, documentación en inglés, localización del repositorio desde la ruta del propio *script* (ya no admite ejecución desde `curl`), espejo de cada *skill* con poda de archivos eliminados, enlaces en `~/.claude/commands/` solo para *skills* propios sin pisar comandos ajenos y limpieza de enlaces colgantes
- refactor: endurecer y documentar en inglés los *scripts* de `scripts/` y `scripts/atlassian/` (`backup_file.sh`, `backup_rsync_snapshot.sh`, `quick_bkp.sh`, `verify_backups.sh`, `cst_date.sh`, `git-init-context.sh`, `graph_auth.py`, `confluence-lib.sh`, `confluence-management.sh`, `atlassian-env.sh`, `find_marked_comment.py` y `adf_lib.py`)
- docs: revisar de forma transversal los *rulesets*, CoT, *skills*, plantillas y documentos (`AGENTS.md`, `README.md`, `PHILOSOPHY.md`, `docs/`) para homologar la ortografía británica (*licence*, *organisation*, *specialisation*), simplificar `cot/context.md`, `cot/licensing.md` y `cot/git_init.md`, y apuntar la especialización técnica de `AGENTS.md` a la sección canónica de `PHILOSOPHY.md`
- docs: precisar en `AGENTS.md` que el código y sus comentarios van en inglés internacional (UK), que `/commit` valida la identidad de git una vez por sesión y prepara todo con `git add -A`, que cada `/commit` produce un solo *commit* y que `commit_flow` es un respaldo manual que aborta si `CHANGELOG.md` no tiene cambios
- refactor: eliminar `cot/git_workflow.md`, `rulesets/COMMIT_LANGUAGE_PROTOCOL.md` y `rulesets/TODO.md` por obsoletos o duplicados, e integrar la regla de idioma de *commits* en `rulesets/COMMITTING.md` y `cot/committing.md`

## [2026-10-13] - Ejecutar `/changelogger` y `/commit` en subagentes y excluir marca y firma de la GPLv3

- feat: agregar a `/commit` (`.agents/skills/commit/SKILL.md`) el argumento opcional de modelo autor `/commit [modelo]` (`opus5.5`, `sonnet5.5`, `haiku4.5`, etc.: minúsculas, sin espacios y con versión obligatoria, validado con `^(opus|sonnet|haiku|fable|mythos)[0-9]+(\.[0-9]+)?$`), de modo que el *trailer* `Co-Authored-By` acredite a `Claude <Familia> <versión>` en lugar del modelo del subagente bifurcado, que solo empaqueta el *commit*; un argumento inválido o sin versión detiene el flujo antes del *staging*, y `/commit help` muestra el uso y la tabla de modelos válidos sin ejecutar ningún comando de git
- docs: sincronizar `cot/committing.md` con el argumento de modelo autor de `/commit` (construcción del *trailer*, validación y `help`) y documentar en `AGENTS.md` cómo pasarlo, con ejemplos y el comportamiento sin argumento
- docs: documentar en `AGENTS.md` que `/changelogger` y `/commit` corren en Claude Code como subagentes bifurcados en Claude Sonnet 5.5 (`context: fork`, `model: claude-sonnet-5-5`, `background: false`), porque un contexto pequeño y nuevo cuesta menos que cambiar de modelo en línea en una sesión larga, cuya caché depende del modelo
- feat: agregar al *frontmatter* de los *skills* `changelogger` y `commit` las llaves `context: fork`, `agent: general-purpose`, `model: claude-sonnet-5-5` y `background: false`, con una nota de ejecución que indica que el subagente no recibe el historial de la conversación, reúne todo desde el repositorio e informa el resultado en español mexicano; otras herramientas ignoran esas llaves y ejecutan el *skill* en línea
- fix: precisar en `/commit` que, cuando el *skill* corre bifurcado en otro modelo, el *trailer* `Co-Authored-By` nombra al modelo que realmente hizo el *commit* (el del subagente) y no al de la sesión principal
- docs: agregar el archivo `NOTICE` que excluye de la GPLv3 los logotipos de Kabat One (`templates/mail/assets/Kabat-One-*.png`) y las imágenes de firma personal (`templates/mail/assets/ralvarez_firma*.png`), con resumen en inglés, indicación de sustituirlos o eliminarlos al reutilizar el repositorio y recordatorio de que los datos sensibles viven solo en el `.env` no versionado
- docs: referenciar el archivo `NOTICE` en el pie de licencia de `README.md`

## [2026-10-12] - Crear `/sdd-readiness` y *scripts* de Confluence en ADF

- docs: registrar en `AGENTS.md` que el historial de git no se reescribe para eliminar datos sensibles pasados y que la protección aplica de aquí en adelante
- fix: mover los datos sensibles de los archivos versionados al `.env` no versionado, porque el repositorio es público: marcadores en los ejemplos de `/kube` y `/kubetbs` (IP y nombres de clientes), *placeholders* `{GATEWAY_IP}`, `{JENKINS_URL}`, `{JENKINS_FOLDER}` y `{NAMESPACE}` en `templates/mail/delivery_template.html` (llenados con `MAIL_*` según `rulesets/MAIL.md`, `/mail` y `cot/mail.md`), `{DIRECCION}` y `{TELEFONO}` en el pie de `rulesets/LATEX.md` (`LATEX_CONTACT_*`), y sitios de Atlassian como marcadores en `.env.example` y sin valor por defecto en `confluence-lib.sh`, que ahora exige `CONFLUENCE_BASE`; `.env.example` se reorganiza por secciones y `AGENTS.md` y `README.md` documentan la regla
- fix: estabilizar `npm run check:links`: subir en `.markdownlinkcheck.json` el `timeout` a 20 s y los reintentos a 4 con espera de 5 s, e ignorar `https://www.gnu.org/licenses/`, cuyo servidor corta conexiones repetidas y causaba fallas intermitentes; apuntar el *badge* de GPLv3 de `README.md`, `/styling` y `rulesets/STYLING.md` a `gpl-3.0.html`, la URL que sí responde
- style: cambiar la plantilla de LaTeX de `rulesets/LATEX.md` y `cot/latex.md` a la marca Kabat One: color de acento `midday` (`#00A1FF`) en lugar de `promad` (`#00B2E0`) para bordes de tabla y acentos, y logotipo `Kabat-One-600.png` copiado desde `~/rules/templates/mail/assets/` en lugar de `promad-logo.png`
- docs: cambiar la identidad laboral de Promad Business Solutions a Kabat One en el contexto laboral, la atribución, el glosario y las líneas legales (*copyright* y pie de licencia MIT) de `AGENTS.md`, `README.md`, `PHILOSOPHY.md`, `rulesets/` (ATTRIBUTION, CORPORATE, GIT, GLOSSARY, LATEX, LICENSING, STYLING), `cot/git_init.md`, `cot/licensing.md` y los *skills* `licensing` y `styling`; la detección de proyectos laborales reconoce Kabat One y `@kabatone.com` y conserva Promad para repositorios antiguos; se mantienen las URL reales de `promad.com.mx` y la paleta y el logotipo de LaTeX
- fix: usar la llave `~/.ssh/kone` en lugar de la inexistente `~/.ssh/promad_ed25519` en `scripts/git-init-context.sh`, y nombrar el color Midday (`--midday`) en lugar de «PROMAD» en las reglas de formato de `rulesets/STYLING.md`
- fix: reparar `npm run check:links`: recorrer los `.md` con `find` y `xargs` porque `markdown-link-check` no expande *globs*, y corregir `.markdownlinkcheck.json`, cuyos `ignorePatterns` en texto plano hacían que se omitieran todas las ligas; ahora ignora solo `mailto:`, `localhost`, IP privadas y marcadores de plantilla, y resuelve `~/rules/` contra la raíz del repositorio
- docs: actualizar `AGENTS.md` (lista completa de 16 *skills*, formato real de CoT según `cot/_template.md`, flujo `/changelogger` + `/commit` con `git commit -F`, `docs/` y `scripts/atlassian/` en la estructura, sección de Confluence y Jira, regla de secretos y ortografía británica) y `README.md` (idioma en Confluence, `/sdd-readiness` en el diagrama de uso diario y `find-marked`)
- fix: incluir el texto de los nodos `status` en `plain_text()` de `adf_lib.py`, para que `/sdd-readiness` lea el puntaje, el veredicto y los bloqueadores de la evaluación anterior, que van en insignias de estado
- fix: corregir en `/sdd-readiness` la detección de la evaluación anterior, que buscaba el pie `Automated review with /sdd-readiness` en el JSON del ADF y fallaba porque el pie mezcla texto y `code`; agregar `plain_text()` a `adf_lib.py`, el *script* `find_marked_comment.py` y el comando `confluence-management.sh find-marked <page_id>`, que busca la marca en el texto plano de cada comentario y de sus respuestas y devuelve el hilo raíz y la evaluación más reciente; las reevaluaciones responden siempre al comentario raíz
- feat: etiquetar por defecto en los comentarios de `/sdd-readiness` a las personas de `SDD_READINESS_MENTIONS` (`accountId|Nombre` en el `.env` no versionado, con ejemplo en `.env.example`), con una línea `cc` de menciones tras el panel de veredicto y aviso en el borrador de a quién se notificará
- feat: crear el *skill* `/sdd-readiness <enlace a Confluence>`, su CoT `cot/sdd_readiness.md` y la rúbrica `rulesets/SDD_READINESS.md` para evaluar si una especificación está lista para ejecutarse con OpenSpec: nueve dimensiones ponderadas con evidencia obligatoria (incluida Platform Readiness con despliegue, *rollback*, monitoreo, *logs*, trazas, capacidad, recuperación ante desastres, secretos, configuración y CI/CD), siete bloqueadores, detección de inconsistencias, veredicto y vista previa del *change* de OpenSpec, publicados como comentario ADF en la página solo tras confirmar el borrador, con respuesta en el hilo en reevaluaciones
- feat: incorporar `scripts/atlassian/` desde `ops/jira` (`adf_lib.py`, `confluence-lib.sh`, `confluence-management.sh` y el cargador `atlassian-env.sh`), con nuevos comandos para leer y publicar comentarios al pie en ADF vía API v2 (`get-comments`, `get-replies`, `comment-adf`, `reply-adf`) y nodos ADF adicionales (`status`, `decision_list`, `expand`, `rule`, `date_node`)
- feat: extender `scripts/sync_global.sh` para copiar `scripts/atlassian/` y el `.env` local con permisos 600 a `~/rules/` cuando el repositorio vive en otra ruta, y avisar si falta el `.env`
- chore: ignorar `.env` y `.env.*` en `.gitignore` y agregar la plantilla versionada `.env.example` con las credenciales Atlassian
- docs: establecer en `rulesets/LINGUISTICS.md` que todo lo que se publica en Confluence (páginas y comentarios) va en inglés internacional (UK)
- docs: actualizar `README.md` con `/sdd-readiness`, `SDD_READINESS.md`, `scripts/atlassian/`, la sincronización del `.env` y los *badges* (25 CoTs, 16 *skills*, 21 *rulesets*)

## [2026-10-07] - Generalizar `/release` y resolver dinámicamente la atribución de *commits*

- docs: actualizar `README.md` al estado actual del repositorio: agregar los *skills* `/release`, `/bmail`, `/kube`, `/kubetbs` y `/aws-naming` y corregir la firma de `/mail`; listar los *rulesets* faltantes (COMMIT_LANGUAGE_PROTOCOL, RELEASING, CRITICAL_COT_READING, BMAIL, KUBE, KUBETBS, LATEX, VAULT) y `docs/SYNC.md`; reflejar inglés internacional (UK) para código y *commits* e idioma principal del repositorio para CHANGELOG y *releases*; agregar `/release` al diagrama de uso diario y a los CoT rápidos, los *scripts* `cst_date.sh`, `graph_auth.py` y `quick_bkp.sh`, y precisar cuándo `sync_global.sh` copia `cot/`, `rulesets/` y `templates/`
- fix: derivar en `/release`, `cot/release.md` y `rulesets/RELEASING.md` el proyecto (`dueño/repo`) de la URL de `origin` en lugar de `gh repo view` y pasar siempre `--repo` a `gh`, para que en un *fork* la release no se publique en el repositorio de origen; agregar verificación de que el repositorio de origen no recibió la versión nueva
- feat: generalizar `/release`, `cot/release.md` y `rulesets/RELEASING.md` para cualquier repositorio en GitHub (`gh`) o GitLab (`glab`): detección de plataforma por `origin`, flujo con o sin rama `dev`, validación de árbol limpio y rama sincronizada, validación SemVer de la versión pedida contra los cambios, notas derivadas del CHANGELOG y de los *commits* en el idioma principal del repositorio, sección de cambios incompatibles y *baselines* por proyecto declarados en su `AGENTS.md` (con `zabbix-k1` como ejemplo)
- feat: resolver dinámicamente el *trailer* `Co-Authored-By` en `/commit`, `cot/committing.md` y `rulesets/COMMITTING.md`: usar la línea de atribución que proporcione la herramienta para la sesión, o construirla con la identidad que reporta la propia sesión, y omitirla avisando al usuario si no se puede determinar; eliminar ejemplos con nombre y versión de modelo fijos y conservar solo los correos de atribución por proveedor

## [2026-10-06] - Alinear colores de acento de correo con la paleta Kabat One

- feat: homologar inglés internacional (UK) como idioma de mensajes de *commit* en `cot/committing.md`, `rulesets/COMMITTING.md`, `rulesets/COMMIT_LANGUAGE_PROTOCOL.md` y `AGENTS.md`, y actualizar la declaración «LANGUAGE CHECK» de `/commit` para citar la regla CRÍTICO de idioma en lugar de un número de línea fijo
- feat: precisar en `/commit` (`.agents/skills/commit/SKILL.md`) que los mensajes de *commit* se redactan en inglés internacional (UK), en paridad con `rulesets/LINGUISTICS.md`
- docs: precisar en la sección «Analogía con el inglés» de `rulesets/LINGUISTICS.md` que todo lo redactado en inglés en estos repositorios (mensajes de *commit*, código y `CHANGELOG.md` de repositorios en inglés) usa inglés internacional (UK) con ortografía británica, conservando el argumento de dominio cultural que sustenta el español mexicano
- feat: redefinir la regla de idioma de `/changelogger` y `cot/changelog.md` por idioma principal del repositorio (personal o laboral) en lugar de la excepción por repositorio colaborativo: conservar el idioma de las entradas existentes, si no, el de `README.md` y la documentación, inglés internacional (UK) cuando hay varios idiomas sin uno principal y español mexicano como valor predeterminado; agregar formato base y encabezado de archivo nuevo en ambos idiomas, y reglas de revisión y tipografía por idioma
- feat: agregar a `/changelogger` y `cot/changelog.md` la excepción de idioma para repositorios colaborativos en inglés (personales o laborales): redactar entradas en inglés UK como idioma neutro de colaboración, con criterios de detección (entradas previas en inglés, o documentación en inglés y más de un colaborador), convenciones ortográficas UK y consulta al usuario ante señales ambiguas
- docs: actualizar la fecha de «Última modificación» en `README.md`
- style: aplicar la paleta Kabat One (Midday, Safety, Video, Traffic) a los nodos del diagrama Mermaid del ciclo de vida del *token* en `docs/MAIL.md`
- fix: reemplazar en el paso 7 de `.agents/skills/mail/SKILL.md` los colores de acento genéricos por la paleta de marca Kabat One (Midday, Video, Dispatch, Code), en paridad con `cot/mail.md`
- fix: reemplazar en el paso 5 de `cot/mail.md` los colores de acento genéricos por la paleta de marca Kabat One (Midday `#00A1FF`, Video `#7252D8`, Dispatch `#E10613`, Code `#007EB5`) con referencia a `rulesets/MAIL.md`

## [2026-08-24] - Exportar skills a Claude Code y symlink CLAUDE.md

- feat: hacer agnóstico el `Co-Authored-By` del flujo `/commit` en `cot/committing.md`, `.agents/skills/commit/SKILL.md`, `rulesets/COMMITTING.md` y `rulesets/COMMIT_LANGUAGE_PROTOCOL.md`, con ejemplos ilustrativos por herramienta (Claude Code, OpenAI Codex, Google Antigravity, Warp) en vez del valor fijo `Oz <oz-agent@warp.dev>`
- docs: actualizar *badges* de CoTs/Skills/Rulesets en README.md a los conteos reales (24/15/20)
- fix: corregir enlaces relativos rotos en `cot/*.md` y `rulesets/TEACHING.md` (`../../` → `../`) y eliminar referencias muertas a `PROMPTS.md` en `cot/` y `rulesets/GLOSSARY.md`
- fix: reemplazar «Promad Business Solutions» hardcodeado por `[Nombre del cliente]` en `templates/github-readme.md` y `templates/gitlab-readme.md`
- fix: reparar el script `lint:md` de `package.json` (sin *glob*, nunca analizaba archivos) y agregar `.markdownlint.yaml` por directorio (`cot/`, `.agents/skills/`, `docs/`, `templates/`) para excepciones de numeración de listas y HTML inline vía *cascading*, dejando el repositorio en 0 errores de *lint*
- feat: extender `scripts/sync_global.sh` con bloque «Claude Code» que enlaza cada `SKILL.md` ya copiado en `~/.agents/skills/<nombre>/` hacia `~/.claude/commands/<nombre>.md`, replicando el mecanismo validado en el fork rules-els para que Claude Code reconozca `/nombre`
- feat: agregar `CLAUDE.md` como enlace simbólico a `AGENTS.md` para que Claude Code cargue el contexto del proyecto automáticamente
- docs: documentar en `AGENTS.md` y `README.md` el mecanismo de exportación de *skills* a Claude Code y la excepción puntual a la política de rutas canónicas

## [2026-06-22] - Incorporar flujo bmail para correos empresariales en inglés

- feat: estandarizar las siete plantillas de `templates/bmail/` con nueva estructura HTML, bloque de metadatos (from/to/date/subject) y campos opcionales por escenario
- feat: crear el skill `bmail` con selección por tipo de correo, validación de campos y convención de guardado HTML
- feat: agregar CoT `cot/bmail.md`, reglas `rulesets/BMAIL.md` y siete plantillas HTML en `templates/bmail/` para redacción de correo empresarial
- fix: extender `scripts/sync_global.sh` para sincronizar también `cot/`, `rulesets/` y `templates/` al destino global `~/rules`

## [2026-06-19] - Actualizar cita central de filosofía y limpiar cierre del documento

- docs: actualizar la cita principal en `PHILOSOPHY.md` para incluir una formulación completa sobre acceso universal al progreso tecnológico y científico
- fix: eliminar línea cursiva residual duplicada al cierre de `PHILOSOPHY.md` para mantener consistencia editorial

## [2026-06-01] - Crear CoT y *skill* de normalización de assets para AWS S3

- feat: crear `cot/aws_naming.md` estandarizado con formato de plantilla CoT (frontmatter, razonamiento, pasos, conclusión) para normalización de nombres de archivos en S3 y CloudFront
- feat: agregar normalización de extensiones en CoT: `.jpeg` → `.jpg`, soporte para `.png`, `.svg` e `.ico`
- feat: agregar generación de archivo `.tsv` de auditoría con relación nombre original → nombre normalizado
- feat: crear `.agents/skills/aws-naming/SKILL.md` basado en el CoT con instrucciones operativas, ejemplos y regla anti-colisión de nombres

## [2026-05-25] - Actualizar plantilla genérica de correo y agregar logotipo

- docs: documentar regla de anclas en `edit_files`: el campo `search` debe comenzar en el primer carácter de la línea indicada por `search_start_line_number`; regla añadida en `rulesets/STYLING.md`, `cot/styling.md` y `.agents/skills/styling/SKILL.md`
- style: agregar logotipo Kabat One 192px como activo para plantillas de correo HTML
- fix: quitar imagen de firma incrustada de `generic_template.html` y documentar en comentario que solo se incluye en modo `graph` vía CID; los modos `owa` y `mac` delegan la firma a Outlook

## [2026-05-14] - Ajustar flujos de changelogger y commit sin redundancias

- feat: redefinir `/changelogger` y `cot/changelog.md` para ejecutar `git --no-pager status --short` como paso 0 obligatorio antes de la lectura precisa de `CHANGELOG.md` (1-200)
- feat: actualizar `/commit` y `cot/committing.md` para mantener el gate de `CHANGELOG.md` y prohibir viñetas redundantes de edición de changelog en el body del commit

## [2026-05-11] - Reforzar styling con política de fecha única

- docs: precisar `/styling`, `cot/styling.md` y `rulesets/STYLING.md` para eliminar fechas reportadas redundantes y conservar un único campo de «Última modificación»

## [2026-05-10] - Fortalecer flujo de changelog y consistencia de skills

- docs: definir hard stop absoluto en `/changelogger` y `cot/changelog.md`: si no se ejecuta la lectura precisa de `CHANGELOG.md` (1-200), el flujo se detiene y reinicia desde el paso 0
- docs: reforzar `/changelogger` y `cot/changelog.md` con modo incremental de solo adiciones y aborto obligatorio si el diff muestra líneas eliminadas (`-`) sin instrucción explícita
- docs: reforzar `/changelogger` y `cot/changelog.md` con prohibición de anclar desde `# Registro de cambios` y rechazo de parches de inserción que eliminen separadores
- docs: prohibir el patrón `search = encabezado + primer bullet` sin línea en blanco y exigir lectura inicial de `CHANGELOG.md` (1-200) en `/changelogger`
- feat: renombrar el *skill* `/changelog` a `/changelogger` y actualizar referencias operativas en documentación y reglas del repositorio
- feat: reforzar el gate de `/commit` para validar cambios en `CHANGELOG.md` y delegar su edición exclusivamente al flujo `/changelogger`
- fix: endurecer `scripts/sync_global.sh` para limpiar *skills* obsoletos gestionados durante la sincronización global
- docs: actualizar `cot/changelog.md` y el *skill* `changelogger` con reglas explícitas para no editar entradas fuera del día en turno y exigir línea en blanco entre bloques de fecha

## [2026-05-07] - Reforzar protocolo anti-errores en changelog y commit

- feat: hacer explícitos checkpoints anti-errores y anti-patrones en los flujos `/changelog` y `/commit` dentro de los *skills* y CoT (`.agents/skills/changelog/SKILL.md`, `.agents/skills/commit/SKILL.md`, `cot/changelog.md`, `cot/committing.md`)
- feat: formalizar en `rulesets/COMMITTING.md` y `rulesets/COMMIT_LANGUAGE_PROTOCOL.md` puertas obligatorias de validación mínima de `CHANGELOG.md` y checkpoint de idioma antes de commitear

## [2026-05-04] - Homologar formato de CHANGELOG con estándar operaciones-ti

- feat: crear `.agents/skills/release/SKILL.md` para publicar versiones semánticas no interactivas con validación histórica y cierre de flujo en `dev`
- feat: crear `rulesets/RELEASING.md` con reglas canónicas de tageo `vX.Y.Z`, convención de nombre/notas y verificaciones obligatorias post-publicación
- feat: actualizar `cot/release.md` con CoT de publicación no interactiva: validación de baseline, derivación automática de descriptor/notas y secuencia `dev -> main -> tag -> release -> dev`
- feat: migrar `CHANGELOG.md` al formato de encabezado por fecha con bullets tipados directos (`- tipo: ...`) y eliminar subencabezados `### tipo`
- docs: actualizar `.agents/skills/changelog/SKILL.md` y `.agents/skills/commit/SKILL.md` para exigir el nuevo formato de entradas
- docs: actualizar `cot/changelog.md`, `cot/committing.md` y `rulesets/COMMITTING.md` para documentar y validar el formato homologado

## [2026-05-02] - Estandarizar commit detallado con archivo temporal

- feat: hacer explícito el formato de `/tmp/commit-msg.txt` en *skill*, CoT y reglas: bullets en columna 1, truncado manual de líneas largas y continuación alineada con dos espacios
- feat: actualizar `.agents/skills/commit/SKILL.md`: formalizar flujo base para construir `/tmp/commit-msg.txt` con plantilla detallada y ejecutar `git commit -F /tmp/commit-msg.txt`
- feat: actualizar `cot/committing.md`: mover el armado del mensaje detallado a un paso explícito previo al commit y usar `-F` como método principal para commits atómicos
- feat: actualizar `rulesets/COMMITTING.md` y `rulesets/COMMIT_LANGUAGE_PROTOCOL.md`: documentar plantilla detallada, verificación de idioma sobre archivo temporal y ejecución consistente con `git commit -F`

## [2026-04-30] - Regla de edición directa en *skill* commit

- feat: actualizar `.agents/skills/commit/SKILL.md`: incrustar reglas críticas de CHANGELOG directamente en el *skill* para evitar dependencia de referencias anidadas — verificación de entrada existente, técnica obligatoria de `edit_files` (ancla única sin duplicar contenido), orden cronológico inverso e idioma

## [2026-04-28] - Regla de edición de CHANGELOG.md

- feat: actualizar `cot/changelog.md`: agregar paso 6b con regla de oro para `edit_files` (ancla única, sin truncar líneas en `replace`), orden cronológico inverso de bullets dentro de `### tipo` y técnica de inserción al tope sin afectar líneas adyacentes

## [2026-04-23] - Optimizar flujo de *commit* y mejorar *skill* mail

- improve: optimizar `cot/committing.md`: agregar condición de sesión al paso 0 para omitir la validación de identidad en invocaciones subsecuentes dentro de la misma sesión de conversación
- improve: optimizar `.agents/skills/commit/SKILL.md` (repo y global): fusionar pasos de validación (identidad + SSH) en un solo paso condicional; saltar directamente al paso de fecha CST si ya se validó en la sesión
- improve: agregar guard de paso 0 en `.agents/skills/mail/SKILL.md` (repo y global): mostrar ayuda con uso, modos, tipos, asunto y ejemplos cuando se invoca sin parámetros; detener ejecución sin cargar CoT ni reglas

## [2026-04-18] - Cambiar el correo laboral a `kabatone.com`

- docs: actualizar correo laboral en todas las reglas, CoT, *skills* y plantillas: `ralvarez@promad.com.mx` → `ralvarez@kabatone.com` para proyectos laborales (`@incogniadev`) en GitHub y GitLab
- docs: actualizar `rulesets/GIT.md`: bloques de configuración `git config user.email` para proyectos laborales (sección recomendada y pasos manuales)
- docs: actualizar `rulesets/ATTRIBUTION.md`: correo en sección de identificadores digitales laborales y en ejemplo de firma de *commits*
- docs: actualizar `rulesets/LICENSING.md`: plantillas de encabezados en scripts Bash, Python y manifiestos YAML de Argo CD
- docs: actualizar `scripts/git-init-context.sh`: variable `EMAIL` para contexto laboral
- docs: actualizar `cot/git_init.md`: correo en pasos manuales para contexto laboral (Promad)
- docs: actualizar `.agents/skills/git-init/SKILL.md`: bloque de configuración de identidad para contexto `laboral`
- docs: actualizar `.agents/skills/licensing/SKILL.md`: indicadores de contexto corporativo
- docs: actualizar `AGENTS.md`: correo en sección de proyectos corporativos
- docs: actualizar `README.md`: correo en tabla de reglas por contexto

## [2026-03-30] - Crear carpeta `docs/` y separar responsabilidades

- style: actualizar paleta de colores corporativa: reemplazar variables CSS antiguas (`--promad`, `--electric`, `--lavender`) por nueva paleta Kabat One (`--midday`, `--midnight`, `--ice`, `--connect`, `--code`, `--deep`, `--video`)
- style: cambiar texto del `body` de variable de color a negro/blanco según modo claro/oscuro
- style: agregar `a:visited` con color `--video` (#7252D8) y `a:hover` con `--connect` (#31D8FF)
- style: implementar logo dual light/dark con clases `.logo-light`/`.logo-dark` y reglas CSS de visibilidad por modo
- style: actualizar imagen de firma corporativa en pie de página
- style: agregar imagen de firma con dimensiones para HedgeDoc (`ralvarez_firma_728.png`)
- style: agregar tipografías corporativas vía Google Fonts: Space Grotesk (primaria, texto general) y Montserrat (secundaria, encabezados)
- style: aplicar nueva paleta y tipografías a plantillas de correo HTML (`delivery_template.html`, `generic_template.html`): reemplazar colores genéricos por paleta Kabat One (Midday, Midnight, Safety, Traffic, Dispatch, Video, Code, Ice), agregar Space Grotesk/Montserrat con *fallback* Arial
- style: actualizar paleta de colores en `rulesets/MAIL.md` con nombres de la nueva paleta
- fix: eliminar `color` explícito de `.markdown-body` en CSS de HedgeDoc; delegar manejo de color de texto claro/oscuro al tema nativo de HedgeDoc
- fix: detectar WSL en `sync_global.sh` usando `/proc/version` y `$WSL_DISTRO_NAME`; copiar *skills* al home de Windows (`%USERPROFILE%/.agents/skills/`) en lugar del home de Linux, que Warp no puede leer al correr sobre Windows
- docs: crear `docs/SYNC.md`: documentación detallada del mecanismo de sincronización con diagramas Mermaid (flujo general, detección de plataforma, destinos por plataforma, flujo de actualización)
- refactor: mover `MAIL.md` → `docs/MAIL.md`: separar documentación de proceso (Graph API, Entra, OAuth2) de reglas y CoT
- refactor: invertir dirección de referencias: `cot/mail.md` y `rulesets/MAIL.md` ya no apuntan a docs; `docs/MAIL.md` referencia al CoT, *ruleset*, *skill* y script
- refactor: aclarar en README.md qué copia `sync_global.sh` (*skills* y *workflows*) y qué no (`scripts/`, `templates/`, `rulesets/`, `cot/`)
- refactor: agregar `docs/MAIL.md` a la lista de documentos en README.md

## [2026-03-29] - Envío de correo desde CLI con tres modos de entrega

- feat: parametrizar *skill* mail con tres modos de entrega: `/mail <owa|mac|graph> <delivery|generic> <asunto>`
  - `owa`: guardar HTML para copiar y pegar en Outlook Web (Linux)
  - `mac`: abrir borrador en Outlook vía AppleScript con firma nativa (macOS)
  - `graph`: enviar directo vía Microsoft Graph API con firma *inline* CID (cualquier OS)
- feat: crear `MAIL.md`: documentación completa del proceso de registro de aplicación en Microsoft Entra, permisos delegados, *device code flow* y envío vía Graph API
- feat: integrar firma como adjunto *inline* CID en modo `graph` usando `~/rules/templates/mail/assets/ralvarez_firma.png`
- docs: actualizar `cot/mail.md`: agregar pasos 9 y 10 con guardado de archivo y entrega según modo; actualizar razonamiento y conclusión
- docs: actualizar `rulesets/MAIL.md`: flujo de trabajo con tres modos, nueva sección de referencia a Graph API
- feat: crear `scripts/graph_auth.py`: autenticación Graph API con caché de tokens en `~/.graph_tokens.json` (caché → *refresh* silencioso → *device code flow*)
- feat: agregar modo `token` al *skill* mail: `/mail token` para autenticar y cachear el *token* una sola vez (~90 días)
- feat: cambiar firma del modo `graph` a `ralvarez_firma_740.png` (740px = área útil del contenedor de 800px con 30px de *padding*)
- docs: actualizar `MAIL.md`: documentar dimensiones del contenedor (800 − 60 = 740px), ciclo de vida del *token* con diagrama Mermaid, periodicidad y archivos involucrados
- docs: agregar variantes de firma a `templates/mail/assets/`: `_740.png`, `_1024.png`

## [2026-03-28] - *Skill* kube para análisis de clústeres Kubernetes

- feat: crear *skill* kube parametrizado para análisis de clústeres Kubernetes vía SSH: `/kube <llave> <usuario> <ip> <namespace>`
- feat: crear `rulesets/KUBE.md`: reglas de análisis de clústeres (acceso SSH, estructura de manifiestos, comandos de diagnóstico, puertos de observabilidad, convenciones de nombres)
- feat: crear `cot/kube.md`: CoT de 10 pasos para análisis completo (nodos, pods, servicios, VirtualServices, Istio, ArgoCD, manifiestos, *health checks*, observabilidad)
- feat: documentar puertos reales de observabilidad: Kiali 20001 (LoadBalancer), Prometheus 9090 (NodePort), Grafana 3000 (LoadBalancer)
- docs: agregar diagrama de secuencia Mermaid en README.md: flujo *skill* (interfaz) → CoT (*middleware*) → *ruleset* (*backend*)
- feat: crear *skill* kubetbs para *troubleshooting* de microservicios en Kubernetes: `/kubetbs <llave> <usuario> <ip> <namespace> [servicio]`
- feat: crear `rulesets/KUBETBS.md`: metodología de afuera hacia adentro, comandos de diagnóstico, errores comunes (CrashLoopBackOff, ImagePullBackOff, *cross-namespace*)
- feat: renombrar `cot/kubernetes.md` → `cot/kubetbs.md` y agregar referencia a nuevo *ruleset*
- fix: corregir rutas relativas a canónicas (`~/rules/cot/`, `~/rules/rulesets/`, `~/rules/templates/`) en todos los *skills* (kube, kubetbs, mail, git-init)
- fix: corregir conteo de CoTs en README.md: 20 → 22 (faltaban `mail.md` y `kube.md`)
- fix: agregar descripción faltante al encabezado de *workflows* en sección de estructura

## [2026-03-27] - Reestructurar el repositorio y crear *skills*, *workflows* y `sync_global.sh`

- refactor: simplificar estructura de directorios del repositorio
  - renombrar `docs/` → `rulesets/` (más descriptivo del contenido)
  - mover `prompts/cot/` → `cot/` (raíz, eliminar anidamiento)
  - consolidar `prompts/actions/release.md` y `prompts/guides/git_workflow_guide.md` en `cot/`
  - mover `prompts/snippets/cst_date.sh` → `scripts/`
  - mover `prompts/templates/` → `templates/` (raíz)
  - eliminar estructura vacía `prompts/` y subdirectorios
  - actualizar 80+ referencias internas en documentación y CoTs
- refactor: renombrar `WARP.md` → `AGENTS.md`: archivo de reglas de proyecto agnóstico (reconocido por Warp, Claude, Cursor, Copilot, Gemini, etc.)
  - eliminar bloque `<citations>` (artefacto de Warp que no pertenece al archivo versionado)
  - reescribir contenido sin referencias específicas a Warp como producto
- refactor: eliminar archivos obsoletos: PROMPTS.md (redundante con README y CoTs), ROADMAP.md (6 meses sin actualizar), REFACTOR.md (reemplazado por este cambio)
- feat: crear 6 *skills* descubribles por agentes IA en `.agents/skills/`
  - **commit**: flujo completo de *commit* con CHANGELOG obligatorio
  - **changelog**: mantenimiento de CHANGELOG.md con fechas CST
  - **linguistics**: aplicar reglas lingüísticas de español mexicano
  - **context**: detección rápida de contexto de proyecto
  - **backup**: respaldo de archivos/directorios con nomenclatura estándar
  - **licensing**: licenciamiento automático según contexto (GPLv3 vs MIT)
- feat: crear 4 *workflows* YAML parametrizados en `.warp/workflows/`
  - **backup_file**: respaldar archivo/directorio individual
  - **lint_markdown**: ejecutar *markdownlint* en todos los archivos
  - **commit_flow**: flujo completo de *commit* con tipo y descripción
  - **cst_date**: obtener fecha/hora en CST (Ciudad de México)

- docs: actualizar README.md: nueva estructura de directorios, sección de *skills* y *workflows*, corregir comandos de *symlink*
- docs: actualizar PHILOSOPHY.md: reemplazar referencias a ROADMAP.md y TODO.md por AGENTS.md
- docs: actualizar AGENTS.md: rutas a nueva estructura (`rulesets/`, `cot/`)
- fix: corregir rutas de invocación en README.md: usar `~/rules/cot/` (ruta canónica) en lugar de `~/cot/` (dependiente de *symlink*) en ejemplos y diagrama Mermaid
- feat: crear `scripts/sync_global.sh`: script multiplataforma para sincronizar *skills* y *workflows* globales
  - detecta automáticamente macOS, Linux y Windows/WSL
  - copia *skills* a `~/.agents/skills/` y *workflows* a la ruta correcta por plataforma
  - se puede ejecutar desde la copia local o directo desde el repo público

- docs: reescribir sección de configuración inicial en README.md: simplificar a `git clone` + `sync_global.sh`
- docs: eliminar enlace simbólico `~/cot`: no funciona bien en Warp con WSL; usar solo rutas canónicas
- docs: agregar opción de ejecución remota sin clonar previamente
- docs: documentar rutas por plataforma en notas del setup
- docs: documentar acceso a *workflows* YAML vía *Workflow Search* (`Ctrl+Shift+R`) en macOS, Linux y Windows
- docs: marcar como pendiente de validar las rutas de *workflows* en Linux y Windows
- improve: parametrizar *skill* linguistics con argumento `$0` para archivo objetivo: `/linguistics README.md`
- feat: crear *skill* git-init parametrizado con 4 argumentos: contexto (personal/laboral), nombre de llave SSH (se busca en `~/.ssh/`), URL remota y rama
- feat: crear *skill* mail parametrizado para componer correos HTML compatibles con OWA: `/mail <delivery|generic> <asunto>`
- feat: crear `rulesets/MAIL.md`: reglas de composición de correos HTML (restricciones de OWA, `bgcolor` en `<td>`, paleta de colores, *placeholders*)
- feat: crear `cot/mail.md`: CoT de 9 pasos para elaborar correos desde plantillas
- feat: migrar plantillas de correo del repo stab a `templates/mail/` (`delivery_template.html`, `generic_template.html`)
- feat: migrar imagen de firma (`ralvarez_firma.png`) a `templates/mail/assets/` y corregir rutas en plantillas
- feat: agregar paso obligatorio de firma con imagen en *skill* mail
- feat: crear *skill* ssh-import parametrizado para importar llaves SSH a servidores remotos vía GitHub: `/ssh-import <faraday|cad> <user@server>`
  - `faraday` → servidores personales (GitHub: @incognia)
  - `cad` → servidores de clientes (GitHub: @incogniadev)
  - soporta 3 opciones: auto-importación Ubuntu, `ssh-import-id`/`curl` manual y *cloud-init*

- docs: actualizar llaves SSH en todos los archivos: `id_ed25519` → `incognia` (personal), `promad_ed25519` → `kone` (laboral/repos)
- docs: documentar convención de 4 llaves: `incognia` (repos personales), `kone` (repos laborales + infra), `faraday` (servidores personales), `cad` (servidores de clientes)
- docs: actualizar README.md: lista completa de 9 *skills* con sintaxis, 4 *workflows*, 4 llaves SSH (repos + servers), MAIL.md en documentos, sync_global.sh en herramientas
- style: aplicar LINGUISTICS.md a README.md: convertir texto suelto en encabezados (`Definiciones rápidas`, `Ejemplos de comandos`), cursivas en préstamos (*Prompt*, *Chain-of-Thought*), corregir calco «ciclar» → «navegar»
- style: aplicar LINGUISTICS.md a PHILOSOPHY.md: cursiva en préstamo (`Helm *charts*`), corregir calco «desarrollado» → «elaborado» en footer
- style: aplicar LINGUISTICS.md a CHANGELOG.md: cursiva en *overview* y *lint*, corregir calco «comprehensiva» → «exhaustiva», corregir errata «systemáticamente» → «sistemáticamente»
- feat: crear *skill* `styling` parametrizado para aplicar estilo Kabat One a documentos Markdown por plataforma: `/styling <hedgedoc|gitlab|github> [mit|gpl] <archivo>`
  - encabezado con logo Kabat One, timestamp CST y tags YAML (exclusivo HedgeDoc)
  - pie de página con firma corporativa (exclusivo HedgeDoc); *copyright* GPLv3/MIT (solo README.md en GitLab/GitHub)
  - eliminación obligatoria de separadores `---` espurios; badges de licencia obligatorios
- feat: crear plantillas por plataforma en `templates/`: `hedgedoc.md`, `gitlab-readme.md`, `github-readme.md`
- docs: actualizar `rulesets/STYLING.md`: nuevo branding Kabat One, estructura por plataforma, tabla de diferencias de sintaxis, reglas de badges y plantillas
- docs: actualizar `cot/styling.md`: reforzar regla de eliminación de `---` con paso programático
- docs: actualizar `cot/changelog.md`: agregar validación obligatoria de entrada existente antes de crear encabezado nuevo para la misma fecha
- docs: aplicar *styling* GitHub (GPLv3) a `README.md`: timestamp CST, corregir jerarquía `###` → `##` en «Definiciones rápidas», actualizar badge *Skills* (9 →10), agregar `/styling` a lista de *skills*
- docs: aplicar *styling* GitHub a `PHILOSOPHY.md`: timestamp CST, eliminar 2 separadores `---` espurios (antes de `## Referencias` y antes del *copyright*)
- docs: corregir formato de timestamp en `README.md` y `PHILOSOPHY.md`: sustituir `<div style>` por cursiva Markdown puro (`*Última modificación: ...*`) — GitLab y GitHub eliminan atributos `style`
- docs: agregar frontmatter YAML (`title:`, `description:`) a plantillas y reglas de GitLab/GitHub: GitHub renderiza como tabla horizontal, GitLab como bloque de código; actualizar tabla de compatibilidad en `rulesets/STYLING.md`
- docs: rastrear imágenes del logo Kabat One en `templates/mail/assets/`: variantes de 100, 160, 200 y 600 px
- docs: restringir frontmatter YAML (`title:`, `description:`) a README.md exclusivamente en GitLab/GitHub (criterio similar a licencia); otros documentos solo llevan H1 y timestamp
- docs: agregar frontmatter YAML a `README.md`; actualizar timestamps en `README.md` y `PHILOSOPHY.md`
- docs: corregir error YAML en `README.md`: entrecomillar valores con comillas dobles; valores con `:` sin comillas causan «mapping values are not allowed» en GitHub; actualizar plantillas y *skill* con la misma regla
- docs: corregir rutas relativas en todos los *skills*: sustituir referencias como `cot/X.md` y `rulesets/X.md` por rutas absolutas `~/rules/cot/X.md` y `~/rules/rulesets/X.md` para evitar que el agente las busque en `~/.agents/skills/` en lugar de `~/rules/`

## [2026-03-23] - Reglas para documentos LaTeX y separadores en el CoT de *styling*

- feat: crear rulesets/LATEX.md: referencia completa de reglas para generar documentos LaTeX con XeLaTeX en Fedora (fuentes, tablas con `tabularx`+`booktabs`, bloques de código con `tcolorbox`, paleta PROMAD, encabezado/pie estándar, instalación de paquetes con `dnf`)
- feat: crear cot/latex.md: CoT de 8 pasos para generar documentos LaTeX desde cero usando el Markdown como referencia de contenido
- feat: documentar razón crítica para NO usar pandoc directo: tablas inconsistentes, bloques de código con fondo roto y encabezado/pie incontrolables
- docs: agregar regla crítica en cot/styling.md (paso 5): eliminar todos los `---` del cuerpo del documento; el único permitido es el que precede inmediatamente a `## Contacto`

## [2026-02-26] - Actualizar el título profesional y el correo corporativo en `STYLING.md`

- docs: actualizar STYLING.md: cambiar título profesional de «Ingeniero DevOps» a «Líder DevOps» y correo corporativo de promad.com.mx a kabatone.com en plantilla de firma

## [2026-01-23] - Actualizar las fechas de *copyright* a 2026

- docs: actualizar fechas de copyright de 2025 a 2026 en README.md, PHILOSOPHY.md, rulesets/VAULT.md, rulesets/LICENSING.md y cot/licensing.md
- docs: actualizar fechas de ejemplo en rulesets/LICENSING.md de 2025-07-30 a 2026-01-23 en plantillas de encabezados para scripts Bash, Python y manifiestos YAML
- docs: actualizar validación de fecha en cot/licensing.md de 2025 a 2026 para verificación de footer en README.md

## [2025-12-29] - Planear la refactorización de la estructura de carpetas

- docs: crear REFACTOR.md: checklist detallado para refactorización de estructura de directorios (9 fases, 60+ pasos, comandos ejecutables)
- style: aplicar LINGUISTICS.md a REFACTOR.md: corregir 22 títulos de Title Case a estilo oración, agregar cursivas a préstamos técnicos (*symlink*, *snippet*, *commit*, *push*, *markdown-link-check*, *markdownlint*), corregir calcos del inglés («testing» → «pruebas», «linting» → «análisis estático»)

## [2025-10-15] - Clasificar los CoT como `feat:` en `COMMITTING.md`

- docs: clarificar COMMITTING.md: los archivos CoT se clasifican como `feat:` (funcionalidad automatizada) no `docs:` (documentación)

## [2025-10-11] - CoT para configuración de metadatos de GitHub sin editores

- feat: crear cot/github_metadata.md: CoT funcional para configuración de repositorios GitHub evitando editores interactivos

## [2025-09-22] - Automatización de licenciamiento basado en análisis de proyecto

- docs: crear cot/licensing.md: CoT automatizado que aplica licenciamiento apropiado (MIT para proyectos laborales, GPLv3 para personales) analizando indicadores en README.md
- docs: implementar detección automática de naturaleza del proyecto: buscar menciones de "Promad", correo corporativo vs "@incognia", correo personal
- docs: aplicar plantillas completas de licenciamiento según reglas establecidas en ../../rulesets/LICENSING.md
- docs: generar archivo LICENSE con texto completo de licencia apropiada (MIT License o descargar GPL v3)
- docs: agregar footer de licenciamiento correcto al README.md con información de copyright y distribución
- docs: incluir validación programática para verificar creación correcta de archivos y aplicación de cambios

## [2025-09-19] - Priorización del flujo de trabajo diario con CoT y badge de cobertura

- docs: actualizar README.md: priorizar flujo de trabajo diario con CoT moviendo sección a posición prominente después del *overview* académico
- docs: documentar configuración inicial completa: clonado en ~/rules y creación de enlace simbólico ~/cot para acceso rápido
- docs: especificar compatibilidad con macOS y Linux para el flujo de enlace simbólico
- docs: agregar ejemplos de uso diario con rutas cortas (~/cot/committing.md, ~/cot/context.md, ~/cot/changelog.md)
- docs: enfatizar principio operativo: documentos rulesets/ para lógica vs CoT cot/ para herramientas de trabajo diarias
- docs: incluir comandos para recrear enlace simbólico y notas de troubleshooting
- docs: agregar badge CoT Coverage (43%) con enlace al ROADMAP para seguimiento visual del progreso
- docs: reorganizar README para mostrar flujo de trabajo como información prioritaria inmediatamente después del contexto académico
- docs: agregar diagramas mermaid para ilustrar visualmente el flujo de configuración inicial y el flujo de uso diario de CoT
- docs: crear diagrama de configuración (flowchart TD) mostrando proceso desde sistema limpio hasta configuración completa
- docs: incluir diagrama de uso diario (flowchart LR) con opciones de CoT más comunes y convergencia hacia ejecución en LLM
- docs: aplicar colores diferenciados: rosa para inicio, verde para éxito, azul para referencias conceptuales
- docs: integrar diagramas orgánicamente con comandos paso a paso y ejemplos de invocación para mejor *onboarding*
- fix: corregir comando de enlace simbólico en configuración inicial: usar `ln -s ~/rules/prompts/cot cot` (sin ~ en destino) para correcta creación de enlace local
- fix: actualizar comando de recreación de enlace para mantener consistencia con la sintaxis corregida
- fix: aplicar reglas lingüísticas de LINGUISTICS.md al README.md: corregir calco del inglés "desarrollado" por "elaborado" en footer del proyecto
- fix: verificar todos los títulos y encabezados (25 líneas encontradas): confirmar uso correcto de estilo oración sin "Título Con Cada Palabra En Mayúscula"
- fix: validar uso correcto de préstamos técnicos en cursiva (*commit*, *bare-metal*, *CoT*, *pipeline*, etc.) y terminología en español mexicano estándar

## [2025-09-18] - Mejoras integrales a CoT de contexto y committing para infraestructura y cuentas múltiples

- docs: afinar cot/context.md v2.1: agregar búsqueda de READMEs en subdirectorios de segundo y tercer nivel para proyectos colaborativos con múltiples equipos
- docs: extender detección técnica para incluir archivos de configuración de Kubernetes en todo el repositorio (no solo raíz)
- docs: agregar búsqueda exhaustiva de archivos kubeconfig, kube.config y .kubeconfig en cualquier nivel del repositorio
- docs: incluir búsqueda completa de configuraciones Talos: talosconfig, talos.config y .talosconfig para uso con comandos EXPORT
- docs: ampliar detección de manifests YAML de Kubernetes: buscar deployment, service, ingress, configmap, secret en profundidad
- docs: incluir detección de directorios estándar de Kubernetes: k8s/, kubernetes/, manifests/
- docs: agregar soporte para docker-compose.yaml además de docker-compose.yml
- docs: reorganizar detección por categorías: lenguajes/frameworks, contenedores/orquestación, configuración de clusters, CI/CD
- docs: expandir documentación de hallazgos para incluir orquestación, configuración de clusters y READMEs adicionales
- docs: agregar lectura automática de READMEs encontrados en subdirectorios con primeras 20 líneas
- docs: incluir detección de GitLab CI (.gitlab-ci.yml) además de GitHub Actions
- docs: extender cot/context.md para buscar archivos AGENTS.md y .warp.md en el análisis de documentación del proyecto
- docs: incluir ambas variantes (AGENTS.md estándar y .warp.md como *dotfile*) en verificación de existencia y lectura automática
- docs: agregar referencias específicas para configuración y reglas de proyecto en sección de Referencias del CoT
- docs: crear AGENTS.md con guía completa para instancias futuras de WARP terminal en este repositorio
- docs: incluir descripción del propósito del repositorio (reglas técnicas, filosofía y CoT para LLM)
- docs: documentar filosofía central: combatir mercenazgo, egoísmo técnico y pérdida de identidad cultural
- docs: especificar comandos de desarrollo común: lint markdown (npm run lint:md), verificación de enlaces, scripts de respaldo
- docs: detallar flujo de commits crítico: actualizar CHANGELOG.md primero, luego add/commit/push
- docs: documentar arquitectura de directorios: rulesets/ (reglas), prompts/ (CoT y plantillas), scripts/ (herramientas)
- docs: incluir contextos duales: personal (@incognia, GPLv3) vs corporativo (@incogniadev, MIT)
- docs: especificar sistema Chain-of-Thought con formato estructurado (Razonamiento, Pasos, Conclusión)
- docs: documentar manejo crítico de zona horaria CST (UTC - 6 horas, nunca solo agregar sufijo)
- docs: incluir especialización técnica: Kubernetes, GitOps, mallas de servicios, observabilidad
- docs: definir 7 reglas clave incluyendo lectura completa de CoT y flujo obligatorio de CHANGELOG
- docs: establecer integración con otros repositorios mediante rutas ~/rules/
- improve: afinar cot/committing.md v1.1: agregar validación visual de identidad activa para usuarios con múltiples cuentas y llaves SSH
- improve: incluir display obligatorio de email, nombre, llave SSH y remoto antes de proceder con commits
- improve: agregar verificación crítica para confirmar que la identidad mostrada coincide con la esperada para el repositorio
- improve: incorporar pistas específicas para usuarios con cuentas múltiples en sección de conclusiones

## [2025-09-17] - Mejoras críticas para cálculo preciso de zona horaria CST y reorganización estructural

- feat: crear cot/context.md v2.0: CoT genérico portable para cualquier proyecto con detección automática de tecnologías (Node.js, Python, Go, Rust, Java, Docker), análisis de estructura con *tree*, instalación multiplataforma (*dnf*, *apt*, *apk*, *pacman*, *brew*) y identificación de archivos de documentación estándar
- docs: actualizar README.md: añadir referencia a CoT genérico context.md en sección de uso rápido
- docs: actualizar ROADMAP.md: incrementar estadísticas de CoT (14→15 archivos, 57%→60% independientes), documentar progreso *Sprint* 1 con CoT completado y actualizar infraestructura completada con características del nuevo CoT
- docs: consolidar ROADMAP.md en raíz combinando infraestructura CoT con análisis de cobertura específica
- docs: consolidar ROADMAP.md en raíz combinando infraestructura CoT con análisis de cobertura específica
- docs: corregir sistemáticamente errores de *lint* Markdown en archivos principales (README, ROADMAP, CHANGELOG, PROMPTS, PHILOSOPHY)
- docs: añadir espacios en blanco alrededor de encabezados y listas según MD022/MD032
- docs: corregir enlaces huérfanos tras movimiento de rulesets/ROADMAP.md a raíz
- docs: especificar lenguajes en bloques de código y corregir prefijos de listas ordenadas
- docs: instalar y configurar npm/nodejs para verificación de enlaces y lint automático
- docs: crear CoT para mantenimiento de *changelog* en cot/changelog.md con corrección de errores comunes: orden cronológico inverso, cálculo preciso de CST, detección de duplicados y consistencia lingüística en español mexicano
- docs: agregar referencia lógica en cot/committing.md hacia CoT de *changelog* para flujo coherente de actualización
- docs: agregar validación de configuración de repositorio en CoT de *committing* con referencia a CoT de git_init para repos no configurados
- docs: mejorar validación para detectar remotos HTTPS vs SSH: si `git remote -v` muestra https:// indica configuración incorrecta
- docs: actualizar README.md y ROADMAP.md con menciones de CoT de *changelog* y mejoras a CoT de *committing* con validación SSH
- docs: aplicar reglas lingüísticas a ROADMAP.md: corregir títulos a estilo oración y agregar cursivas a préstamos técnicos (*Sprint*, *commits*, *timestamps*)
- docs: aplicar reglas lingüísticas a CHANGELOG.md: agregar cursivas a préstamos técnicos (*commit*, *git log*, *push*, *hook*, *prompt*, *git status*)
- fix: corregir enlaces relativos rotos en cot/changelog.md tras movimiento de ubicación inicial
- refactor: mover CRITICAL_COT_READING.md de raíz a rulesets/ para mejor organización
- refactor: consolidar CRITICAL_COMMIT_LANGUAGE.md y COMMIT_LANGUAGE_PROTOCOL.md en rulesets/COMMIT_LANGUAGE_PROTOCOL.md unificado
- refactor: limpiar raíz del repositorio eliminando archivos duplicados y moviendo protocolos a rulesets/
- refactor: remover directorio .githooks/ y *hook* pre-*commit* no funcional para simplificar estructura
- refactor: actualizar referencia en CHANGELOG.md para reflejar nueva ubicación de archivos
- refactor: eliminar sección de *git hooks* del README.md
- docs: reforzar instrucciones de timezone en cot/committing.md para evitar error común de rotular CST a horas UTC
- docs: añadir verificación obligatoria con `TZ=America/Mexico_City date` para obtener tiempo CST real
- docs: incluir ejemplos prácticos de conversión: UTC 14:30 → CST 08:30, UTC 03:15 → CST 21:15 (día anterior)
- docs: enfatizar cálculo matemático preciso: CST = UTC - 6 horas con manejo correcto de cambio de día
- docs: actualizar README.md con sección mejorada de fechas/horas CST y ejemplos de verificación
- docs: añadir comando para comparar UTC vs CST y ejemplos matemáticos de conversión

## [2025-09-10] - Mejoras al CoT *linguistics* y corrección crítica de regla de idioma en *commits*

- improve: mejorar cot/linguistics.md con validación programática obligatoria para evitar aplicación superficial
- improve: agregar comando obligatorio `grep -n "^#" archivo.md` en paso 6 para validación sistemática de títulos
- improve: requerir documentación explícita de cada título encontrado y su corrección aplicada
- improve: añadir sección de verificación obligatoria antes de completar el CoT
- improve: prevenir omisión de corrección de Title Case mediante verificación programática forzada
- fix: corregir inconsistencia en regla de idioma de *commits*: TODOS los mensajes de *commit* deben estar en inglés internacional
- fix: actualizar cot/committing.md línea 15: enfatizar «CRÍTICO» para mensajes de *commit* en inglés
- fix: actualizar referencia en rulesets/COMMIT_LANGUAGE_PROTOCOL.md para mantener consistencia con el texto corregido
- fix: resolver conflicto entre reglas donde algunos documentos sugerían *commits* en español vs inglés
- fix: clarificar distribución de idiomas: *commits* en inglés, documentación en español mexicano

## [2025-08-31] - Reestructuración completa del CHANGELOG

- docs: reestructurar CHANGELOG.md: corregir estructura invertida (encabezado al inicio), consolidar secciones duplicadas, eliminar redundancias, estandarizar formato y agrupar micro-cambios relacionados

## [2025-08-29] - Corrección de inconsistencias de formato en CHANGELOG

- docs: corregir inconsistencias de formato en CHANGELOG.md (entrada duplicada, encabezados sin títulos descriptivos y estructura jerárquica)

## [2025-08-28] - Especificación formato título descriptivo CHANGELOG

- docs: agregar regla de título descriptivo para encabezados CHANGELOG.md usando formato '[YYYY-MM-DD] - Título descriptivo del cambio principal'
- docs: actualizar COMMITTING.md para evitar emojis en CHANGELOG y mejorar *prompt* committing.md con análisis *git status* y *commits* múltiples

## [2025-08-25] - Corrección de editores interactivos y configuración SSH personal

- docs: corregir COMMITTING.md y cot/committing.md para eliminar uso de editores interactivos, especialmente con *git log* (usar --no-pager)
- docs: documentar problema común de `quote>` en *git commit* por escape incorrecto de comillas en mensajes
- fix: configurar repositorio personal para usar identidad personal `incognia@gmail.com` y llave SSH personal (id_ed25519) en lugar de credenciales laborales

## [2025-08-18] - Reorganización de prompts, CoT y mejoras de documentación

- docs: README.md: actualizar título a «Reglas técnicas: prompts y CoT para acelerar el contexto de los LLM» y añadir definiciones breves de «prompt» y «CoT» al inicio
- docs: LINGUISTICS.md: corregir mayúsculas en «Estados Unidos» y añadir nota de nombres propios geopolíticos («Estado de México», «Estados Unidos»)
- docs: LINGUISTICS.md: añadir «Sutilezas de redacción» (no iniciar oración con cifras; evitar terminar párrafos con símbolos/abreviaturas como % o «etc.»; usar «por ciento» y «etcétera»)
- docs: PHILOSOPHY.md: reemplazar comillas rectas por comillas angulares («Agüelo», «Hagrid») según LINGUISTICS.md
- docs: CORPORATE.md: alinear con LINGUISTICS.md (título en estilo oración y guion medio, comillas angulares, préstamos tipográficos, «nube pública» en lugar de «cloud público»)
- docs: TEACHING.md: alinear con LINGUISTICS.md (minúscula tras dos puntos, traducciones en tabla, «preparación» por «setup»)
- docs: cot/linguistics.md: ampliar checklist para cubrir todas las reglas de LINGUISTICS.md en orden lógico (calcos, terminología, verbos, préstamos, tipografía, comillas, sutilezas, siglas, tiempos, fechas CST, nomenclatura, odios, expresiones)
- docs: COMMITTING.md: simplificar flujo a *push* simple (`git push`) y enlazar a configuración inicial en GIT.md
- docs: GIT.md: añadir asistente interactivo post `git init` (configura identidad, `core.sshCommand` y remoto SSH opcional)
- docs: cot/committing*.md: alinear a *push* simple y limpiar artefactos
- docs: cot/committing_{personal,corporate}.md: consolidar en cot/committing.md y actualizar referencias
- docs: cot/git_init.md: nuevo CoT para inicializar repos con SSH siguiendo GIT.md
- docs: prompts/: crear estructura de subdirectorios (templates/, guides/, actions/, snippets/) con ejemplos y README por carpeta
- docs: PROMPTS.md: añadir índice catalogado de prompts por subdirectorio
- docs: BACKUPS.md: ampliar con restauración, verificación, zstd, rsync incrementales, cifrado/offsite, systemd y seguridad/permisos; política de checksums solo para archivos > 100 MB
- docs: cot/backup.md y cot/restore.md: nuevos CoT para ejecutar respaldos y restauraciones
- docs: BACKUPS.md: documentar respaldo rápido en el mismo directorio y su uso
- docs: cot/quick_backup.md: nuevo CoT para respaldo rápido same-dir
- docs: Reorganización: mover documentos temáticos a ./rulesets/ manteniendo PHILOSOPHY.md en la raíz
- docs: Enlaces: corregir referencias cruzadas a documentos movidos en README.md, PHILOSOPHY.md, PROMPTS.md y prompts/* (cot, guides, actions)
- docs: CHANGELOG.md: registrar actualización diaria sin cambios funcionales
- docs: cot/committing_personal.md y cot/committing_corporate.md: eliminados; usar cot/committing.md
- docs: README.md: añadir nota para desactivar MD041 tras el bloque `---` de front matter en CoT, asegurando renderizado correcto
- docs: cot/*: auditoría de MD041 en CoT; confirmada colocación correcta de la etiqueta inmediatamente después del cierre del front matter
- docs: style(md): corrección de espacios finales (MD009) en múltiples archivos (rulesets/*, cot/*, VAULT.md, LINGUISTICS.md, LICENSING.md)
- docs: style(md): correcciones MD012 (eliminar líneas en blanco consecutivas) en TEACHING.md, BACKUPS.md y cot/lint.md
- docs: style(md): correcciones MD022 (líneas en blanco alrededor de encabezados) en múltiples documentos (ATTRIBUTION.md, BACKUPS.md, STYLING.md, TEACHING.md, LINGUISTICS.md, LICENSING.md, PHILOSOPHY.md)
- feat: scripts/git-init-context.sh: asistente interactivo para configurar identidad y SSH (por repo) y remoto SSH opcional
- feat: scripts/backup_file.sh: respaldo de archivo/directorio con compresión zstd y checksums condicionados por tamaño
- feat: scripts/backup_rsync_snapshot.sh: snapshots diarios incrementales con rsync --link-dest
- feat: scripts/verify_backups.sh: verificación masiva de checksums
- feat: scripts/quick_bkp.sh: respaldo rápido en el mismo directorio con fecha CST (YYYY-MM-DD)
- chore: Añadir configuración de linter de Markdown (.markdownlint.yaml) alineada al estilo del repo
- chore: Añadir verificador de enlaces (.markdownlinkcheck.json) con ajustes de tiempo de espera y cabeceras para shields.io
- chore: Inicializar package.json con scripts: `lint:md`, `lint:md:fix`, `check:links`
- ci: Limpiar repo: agregar .gitignore para excluir node_modules/ y artefactos; retirar node_modules/ del control con `git rm -r --cached`
- ci: npm install: error E404 al intentar instalar paquete inexistente `markdownlint-cli2-fix@^0.3.0`; se eliminó del package.json
- ci: Actualizar scripts npm: `lint:md` usa markdownlint-cli2 sin globs (se invoca con npx "**/*.md" "#node_modules")
- ci: Ejecutar linter de Markdown: `npx markdownlint-cli2 "**/*.md" "#node_modules"` → 938 errores en 40 archivos
  - Principales reglas: MD013 (line-length), MD022/MD032 (líneas en blanco alrededor de encabezados/listas), MD040/MD031 (bloques de código sin lenguaje y sin líneas en blanco), MD041 (H1 en primera línea en prompts), MD024 (encabezados duplicados en CHANGELOG)
- ci: Corrección rápida: ajustar enlace en README.md a `./rulesets/STYLING.md` para evitar 404
- ci: Pendientes propuestos: relajar MD013 a 120, desactivar MD041 en `prompts/**`, permitir MD024 en CHANGELOG, añadir lenguaje a bloques de código y líneas en blanco alrededor de encabezados/listas

## [2025-08-17] - Implementación de CoT genérico y roadmap a 90 días

- docs: cot/repo_context.md: CoT genérico para obtener contexto completo de repos GitHub/GitLab (estructura, dependencias, CI/CD, despliegue, estilo, pruebas, licencias y contribución)
- docs: PROMPTS.md: guía inicial de CoT (formato, estilo, referencias) en es_MX; añadir sección de rutas de referencia «~/rules..."
- docs: cot/_template.md: añadir uso de rutas «~/rules...». Ejemplos iniciales: arithmetic (renombrado desde aritmetica), devops, kubernetes, linguistics, styling y committing (personal/corporate) con referencias cruzadas añadidos
- docs: GLOSSARY.md: añadir término «Cadena de razonamiento (Chain-of-Thought, CoT)» con referencias a PROMPTS.md y arXiv
- docs: LINGUISTICS.md: corregir comillas; clarificar tiempos verbales; añadir sección de fechas/horas en CST
- docs: COMMITTING.md: comandos explícitos con TZ=America/Mexico_City; flujo no interactivo para CHANGELOG
- docs: STYLING.md: ejemplos de timestamps en CST (formato corto y largo en es_MX)
- docs: README.md: sección de convenciones de fechas/horas (CST) y enlace a LINGUISTICS; enlaces a ROADMAP y TODO; nota sobre chain-of-thought (Wei et al., arXiv:2201.11903)
- docs: PHILOSOPHY.md: referencias a ROADMAP y TODO en reglas universales
- docs: ROADMAP.md: creado roadmap a 90 días (CoT, evaluación, automatización)
- docs: TODO.md: creado plan táctico CoT (tareas inmediatas)
- docs: TEACHING.md: restablecer énfasis ético en el uso exclusivo de software libre en K-12 y en divulgación; mejoras de redacción y principios transversales (bilingüismo, reproducibilidad, accesibilidad, CST)
- feat: .githooks/pre-commit: *hook* opcional para bloquear 'CST' sin TZ=America/Mexico_City en líneas añadidas

## [2025-08-01] - Refinamiento de LINGUISTICS.md y desarrollo de TEACHING.md

- fix: corregir terminología en LICENSING.md: cambiar "desarrollado por" por "elaborado por"
- fix: alinear terminología con perfil de tecnólogo en lugar de desarrollador
- fix: aplicar corrección tanto en proyectos laborales como personales
- docs: añadir precisión en LINGUISTICS.md para evitar sobre-corrección de títulos de tercer nivel (###)
- docs: agregar regla específica sobre NO corregir mayúsculas en títulos ### ya correctos
- docs: incluir ejemplos claros de títulos de tercer nivel correctos e incorrectos
- docs: extender introducción de PHILOSOPHY.md con dualidad profesional-educativa
- docs: añadir apodos característicos ("Agüelo" en trabajo, "Hagrid" en aula) para reforzar identidad dual
- docs: conectar combate contra males endémicos con democratización del conocimiento técnico
- docs: mantener tono irreverente y español mexicano según LINGUISTICS.md
- docs: mejorar redacción de párrafo de dualidad profesional-educativa con flow más natural
- docs: refinar expresiones mexicanas y conexión directa con combate contra mercenazgo del código
- docs: suavizar transición entre introducción irreverente y sección técnica
- docs: eliminar redundancias entre introducción y sección de intersección profesional-educativa
- docs: integrar mejor dualidad de contextos con el mensaje filosófico general
- docs: extender sección de bilingüismo técnico con realidad del inglés en estudiantes mexicanos
- docs: añadir reflexión sobre distancia cultural vs geográfica con EE.UU. en contexto educativo
- docs: corregir puntuación y gramática en sección de contexto educativo
- docs: añadir cita como epígrafe sobre el progreso tecnológico y científico
- docs: mejorar redacción del epígrafe para incluir desarrollo tecnológico y descubrimientos científicos
- docs: añadir regla de nomenclatura de archivos en inglés internacional en LINGUISTICS.md
- docs: añadir regla específica para archivos Markdown con NOMBRES_EN_MAYUSCULAS.md
- docs: corregir uso incorrecto de mayúsculas después de dos puntos en LINGUISTICS.md
- docs: corregir mayúsculas adicionales en sección de nomenclatura de archivos y odios especiales
- docs: añadir énfasis adicional a regla de mayúsculas después de dos puntos por ser error frecuente
- docs: añadir ejemplos de uso correcto e incorrecto para mayúsculas después de dos puntos
- docs: añadir regla sobre tiempos verbales en documentos: tiempo pasado para reportes, segunda persona para guías
- docs: incluir ejemplos específicos para diferenciar reportes (tiempo pasado) vs guías (segunda persona)
- docs: enfatizar evitar tercera persona impersonal en ambos tipos de documentos
- docs: especificar en COMMITTING.md que el CHANGELOG.md debe usar únicamente fecha sin hora
- docs: agregar GIT.md faltante en la lista de documentos incluidos en README.md
- docs: agregar CHANGELOG.md a las referencias de reglas universales en PHILOSOPHY.md
- docs: cambiar título de README.md para reflejar rol profesional y académico de tecnólogo
- docs: desarrollar TEACHING.md con perfil educativo detallado basado en proyecto Juno
- docs: incluir metodologías pedagógicas innovadoras usando herramientas DevOps
- docs: documentar proyecto Juno como caso de estudio principal en educación STEM
- docs: añadir proyecto Chicxulub como caso de estudio en divulgación científica interdisciplinaria: enfoque programación + geografía + ciencias de la Tierra, métricas de impacto divulgativo y metodología de contextualización histórica
- docs: añadir métricas cuantitativas de impacto educativo (6+ años, 50+ estudiantes, 100+ contenedores) y especificar herramientas técnicas (Docker, JupyterLab, Python)
- docs: incluir filosofía de divulgación científica y contribuciones a la comunidad educativa
- docs: enfatizar actualización obligatoria del CHANGELOG.md en COMMITTING.md con proceso paso a paso
- docs: añadir advertencias y ejemplos de flujo correcto para evitar olvidos en futuras actualizaciones
- docs: añadir filosofía de herramientas libres como parte fundamental de la metodología educativa
- docs: enfatizar uso exclusivo de software libre en entornos educativos
- docs: clarificar compromiso con licenciamiento GPL para todos los contenidos educativos
- docs: documentar principios de libertad de software aplicados a la pedagogía
- docs: añadir filosofía educativa multiplataforma (Linux, Windows, Mac)
- docs: incluir analogía de herramientas para justificar enseñanza en múltiples sistemas operativos
- docs: documentar postura crítica sobre sobreprecio y ética de plataformas cerradas
- docs: enfatizar enseñanza de WSL en Windows como puente hacia entornos Unix
- docs: refinar redacción y estructura de filosofía multiplataforma con secciones claras
- docs: eliminar redundancias en principios fundamentales de competencia técnica
- fix: corregir TEACHING.md para cumplir con reglas de LINGUISTICS.md: cursivas en términos técnicos (*hands-on*), anglicismos (troubleshooting → resolución de problemas, feedback → retroalimentación), formato de préstamos lingüísticos
- fix: corregir experiencia docente en TEACHING.md de 6+ años a 8 años y actualizar métricas de impacto educativo
- fix: corregir terminología en TEACHING.md: "backup" → "respaldo", "debugging" → "depuración", "implementación" → "aplicación", "realizar" → "hacer", "Soporte" → "Compatibilidad"
- fix: reorganizar estructura lógica de TEACHING.md: filosofía → especialización → competencias → proyectos → contexto → divulgación
- fix: ampliar experiencia docente con enfoques Montessori, secundarias activas y programas sociales para poblaciones vulnerables
- fix: añadir sección de intersección profesional-educativa en PHILOSOPHY.md conectando DevOps con pedagogía
- fix: corregir typo en PHILOSOPHY.md: "intersacción" → "intersección"
- fix: corregir especificaciones de zona horaria CST en múltiples documentos (BACKUPS.md, COMMITTING.md, STYLING.md): advertencia sobre conversión correcta UTC-6, uso de TZ="America/Mexico_City", ejemplo práctico 22:21 UTC → 16:21 CST

## [2025-07-31] - Separación GIT/COMMITTING y políticas de respaldo con CST

- docs: agregar referencia a BACKUPS.md en README.md y PHILOSOPHY.md
- docs: incluir BACKUPS.md en la sección de reglas universales que aplican a ambos contextos
- docs: especificar uso obligatorio de zona horaria CST Ciudad de México en COMMITTING.md para fechas del CHANGELOG.md
- docs: agregar comandos SSH específicos por contexto en COMMITTING.md (personal vs laboral)
- docs: crear GIT.md con configuración inicial de cuentas GitHub y GitLab
- refactor: separar responsabilidades entre GIT.md (setup inicial) y COMMITTING.md (flujo diario)
- refactor: eliminar redundancias entre ambos documentos
- refactor: enfocar GIT.md en configuración de repositorios nuevos
- refactor: enfocar COMMITTING.md en flujo de trabajo de *commits* y *push*
- refactor: diferenciar claramente entre AUTHORING.md y LICENSING.md por sus propósitos específicos
- refactor: refactorizar ATTRIBUTION.md para atribución personal en documentos/scripts individuales (solo proyectos personales)
- refactor: refactorizar LICENSING.md para generación de LICENSE en proyectos completos (personal y laboral)
- refactor: especificar que ATTRIBUTION.md se usa únicamente en contexto personal
- refactor: especificar que LICENSING.md aplica para ambos contextos
- refactor: renombrar AUTHORING.md a ATTRIBUTION.md para mejor reflejar su propósito
- refactor: organizar documentos en README.md y PHILOSOPHY.md según su uso: universal, dual, personal único, laboral único
- refactor: clasificar claramente GIT.md como regla universal
- refactor: clasificar CORPORATE.md como regla de uso dual
- refactor: especificar ATTRIBUTION.md como uso exclusivamente personal
- refactor: especificar STYLING.md como uso exclusivamente laboral
- fix: corregir uso de mayúsculas después de dos puntos en README.md para cumplir con LINGUISTICS.md
- fix: renombrar COMMITING.md a COMMITTING.md para corregir error ortográfico
- feat: crear BACKUPS.md con políticas de respaldos y operaciones destructivas, zona horaria CST obligatoria y scripts actualizados con TZ="America/Mexico_City"
- feat: añadir badges informativos al README.md (licencia GPLv3, Markdown, español mexicano) y sección de flujo de decisión para reglas duales
- feat: crear *skill* git-init parametrizado con 4 argumentos: contexto (personal/laboral), llave SSH, URL remota y rama
- style: crear STYLING.md con reglas de estilo para documentos Markdown laborales: paleta corporativa (midnight, electric, lavender), estructura estándar para encabezados/pies, timestamp dinámico en español mexicano
- style: cambiar color de iconos en sección de contacto a --promad para consistencia visual
- docs: actualizar PHILOSOPHY.md para reflejar cambio de nombre de COMMITTING.md y añadir referencia a STYLING.md con alcance laboral
- docs: mejorar documentación de colores CSS con nomenclatura descriptiva
- docs: clarificar que información de licencia y timestamps deben ser dinámicos, no hardcodeados

## [2025-01-30] - Correcciones finales de mayúsculas y alineación con LINGUISTICS

- fix: corregir uso de mayúsculas después de dos puntos en ATTRIBUTION.md para cumplir con las reglas de LINGUISTICS.md
- fix: corregir uso de mayúsculas después de dos puntos en GLOSSARY.md para cumplir con las reglas de LINGUISTICS.md
- fix: corregir casos restantes de mayúsculas después de dos puntos en ATTRIBUTION.md (sección de especialización profesional)
- fix: corregir capitalización del título en README.md ("Ingeniero" → "ingeniero")
- feat: crear *skill* git-init parametrizado con 4 argumentos: contexto (personal/laboral), llave SSH, URL remota y rama
- style: ajustar README.md para mejor alineación con LINGUISTICS.md (uso de minúsculas en listas y corrección de "acomplejos")
- style: actualizar formato de enlaces en PHILOSOPHY.md para que coincida con el estilo de README.md

---

<!-- markdownlint-disable MD036 -->
*Elaborado por Rodrigo Álvarez (@incognia)*
