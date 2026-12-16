# Aprendizajes de la iteración `agora`

*Última modificación: 15 de diciembre de 2026, 20:58 (CST)*

Este documento recoge lo que salió mal al construir `agora`, el *marketplace* personal de FaradaySTEM, a partir de esta receta, y lo que la receta debe cambiar para que no se repita. Todavía no se borra nada: ni `agora`, ni las *specs*, ni el kit. Primero se corrige la receta; después se regenera.

## Qué se construyó

`agora` se armó el 14 de diciembre de 2026 en 24 *commits* (de `af1c10b` a `5a32406`), con dos *plugins*: `git` 0.2.1 y `ai` 0.1.0. El objetivo era uno solo: poder hacer *commits* y mantener el CHANGELOG de los repositorios de FaradaySTEM con *skills* propias, sin usar las de `k1`.

| | Originales (`rules`) | `k1` | `agora` |
|---|---:|---:|---:|
| *Skills* de `git` | 2 (`commit`, `changelogger`) | 7 | 8 |
| Líneas de las *skills* | 256 | 1,221 | 710 |
| *Scripts* | 1 (`commit_trailer.py`, 474 líneas) | 12 (3,298 líneas) | 14 (unas 4,400 líneas) |
| Pruebas | ninguna | sí | unas 3,000 líneas |
| OpenSpec propio | no | sí | unas 1,500 líneas |
| CI | no | GitLab, solo en *merge requests* y rama principal | GitHub, en cada *push* a `main` |

Las dos *skills* originales, con `cot/committing.md`, `cot/changelog.md` y un *script*, ya resolvían lo que hacía falta. `agora` terminó con más código que `k1`, que es un *marketplace* corporativo para un equipo.

## Qué salió mal

1. **Tamaño desproporcionado.** Para hacer *commits* se construyeron ocho *skills*, catorce *scripts*, pruebas, OpenSpec y CI. Mantenerlo cuesta más que el problema que resuelve.
2. **CI en cada *push*.** Un *marketplace* personal de unas cuantas *skills* no necesita un *pipeline* en cada *commit*. Tres trabajos por *push*, sin que nadie lo pidiera.
3. **Herramientas descargadas en cada corrida.** El CI descargaba Gitleaks con `curl` (primero dos veces por corrida, después una, y eso se presentó como mejora en el CHANGELOG) e instalaba Claude Code con `npm` cada vez. Las herramientas se reutilizan desde una imagen o una caché; no se instalan en cada ejecución.
4. **Versiones flotantes en un arnés de seguridad.** Node `22` sin parche fijo, Claude Code sin versión (la última publicada en cada corrida), *actions* fijadas por *tag* (`@v7`) en vez de por *hash*. Nadie revisó si ese Node tenía CVE abiertos. Contradice la regla de versiones exactas de los propios repositorios.
5. **La receta salió peor que su referencia.** `k1` ya fija Node por versión y *digest*, fija Claude Code y no descarga Gitleaks en el CI. Aun así, `kit/ci/gitlab-ci.yaml` usa `node:22-slim` y Claude Code sin versión, y `kit/ci/github.yaml` agregó la descarga de Gitleaks. La receta perdió lo que `k1` ya había aprendido.
6. **Infraestructura para arreglar un defecto de una línea.** Para que los *plugins* funcionaran en Windows, el agente construyó ejecutables falsos para las pruebas, una matriz de CI de tres sistemas operativos y *containers* de Debian y Fedora. El defecto real era un fin de línea CRLF en `LICENSE`. Todo se deshizo.
7. **El agente se adelantó.** Recomendó la opción más grande por omisión, defendió el CI cuando se le cuestionó y tomó una respuesta ambigua («1») como aprobación.

## Causas raíz

1. **`k1` como referencia de resultado.** `k1` es un *marketplace* corporativo de equipo, y el modo personal heredó toda su maquinaria (identidad corporativa, pruebas, CI, OpenSpec, ocho *skills*).
2. **La receta es una especificación, no un generador.** Las *specs* le dicen a un agente qué construir y el agente escribe el código cada vez. Eso no es determinista ni idempotente: dos corridas dan dos *marketplaces* distintos, y cada una reinterpreta (y degrada) lo que ya estaba probado.
3. **Todo desde el principio.** La receta exige las ocho *skills* de `git`, pruebas, CI y la comprobación de Python en la primera versión, en vez de empezar por lo que se usa.
4. **Ninguna regla de arreglo mínimo.** Nada en la receta frenaba al agente antes de agregar infraestructura, pruebas o requisitos.
5. **Ninguna regla sobre herramientas y versiones.** Nada prohibía instalar en cada corrida ni dejar versiones flotantes.

## Qué debe cambiar en la receta

### El kit trae *plugins* terminados

- `git` con `/git:changelogger` y `/git:commit`, tomados de las *skills* originales de `rules` (`.agents/skills/commit/` y `.agents/skills/changelogger/`) y de sus dependencias (`cot/committing.md`, `cot/changelog.md`, `scripts/commit_trailer.py`).
- `ai` tal como está.
- El agente no reescribe ninguna *skill*: se copia.

### Un *script* que construye, no un agente que interpreta

- Un *script* copia el kit al repositorio de destino y sustituye los parámetros de la instancia (nombre, organización, dueño, licencia, idioma).
- Correrlo dos veces seguidas deja `git diff` vacío. Esa es la prueba de idempotencia.
- Las *specs* describen lo que el kit ya hace; no son instrucciones para generarlo.

### Modo personal mínimo

- Sin pruebas, sin CI y sin OpenSpec propio por omisión.
- `claude plugin validate` y Gitleaks se corren en la computadora, antes del *commit*, con las versiones instaladas.
- Las demás *skills* (`init`, `license`, `pr`, `release`, `pr-check`, `changelog`) se agregan una por una, cuando se necesiten.

### Modo de equipo: el CI de `k1`, corregido

- Parte del `.gitlab-ci.yml` de `k1`: imagen por versión y *digest*, Claude Code con versión fija, solo en *merge requests* y en la rama principal.
- Corrige lo que `k1` todavía hace mal: Claude Code se reinstala con `npm` en cada corrida, el trabajo `pages` usa `python:3.15-slim` sin *digest* y se instala git con `apt-get` en cada corrida.
- Una sola imagen propia con Node, Claude Code, Gitleaks y git en versiones exactas, fijada por *digest*, construida una vez y reutilizada por todos los trabajos.
- En GitHub, el mismo criterio: trabajos dentro de esa imagen y *actions* fijadas por *hash*.

### Reglas en el `AGENTS.md` del kit

- Un defecto se arregla con el cambio más pequeño. Antes de agregar infraestructura de pruebas, trabajos de CI, requisitos nuevos o herramientas nuevas, se pregunta en una línea clara.
- Ninguna herramienta se instala en cada ejecución: sale de una imagen o de una caché.
- Ninguna versión flotante: ni `latest`, ni solo el número mayor, ni *tags* de *actions*. Imágenes por *digest*.
- Antes de subir la versión de un *runtime* o de una herramienta se revisan sus avisos de seguridad, y la revisión queda escrita en el *commit*.
- Una respuesta ambigua nunca es aprobación.

### `k1` queda como ejemplo corporativo

`k1` sigue siendo un ejemplo útil del modo de equipo, pero deja de ser la referencia de resultado para cualquier instancia.

## Siguiente paso

1. Corregir esta receta con lo anterior: kit con *plugins* terminados, *script* de construcción, modo personal mínimo, CI de equipo corregido y las reglas del `AGENTS.md`.
2. Vaciar `agora` y confirmar en un solo *commit* lo que genere la receta.
3. Correr la receta otra vez y comprobar que no cambia nada.

El historial de la iteración fallida queda registrado como *issues* cerrados en el proyecto Atlas de FaradaySTEM.
