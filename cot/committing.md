---
domain: workflow
task: seguir COMMITTING.md (validar identidad y CHANGELOG preactualizado, commits atómicos convencionales y push simple)
dificultad: baja
longitud_objetivo: corta
validacion: CHANGELOG detectado como modificado, identidad confirmada y commit/push exitosos
version: "1.8"
last_updated: 2026-12-11
---
<!-- markdownlint-disable MD041 -->

Razonamiento:

- Cumplir el flujo obligatorio: `CHANGELOG.md` debe llegar previamente actualizado; `/commit` SOLO valida ese prerrequisito y luego ejecuta *add*, *commit* y *push* (ver «~/rules/rulesets/COMMITTING.md» ([../rulesets/COMMITTING.md](../rulesets/COMMITTING.md))).
- Si `CHANGELOG.md` no tiene cambios respecto al repositorio, abortar y delegar la actualización a `/changelogger`.
- *Commits* atómicos: cada *commit* representa un solo cambio lógico. Analiza `git status` y, si los cambios son de tipos mezclados (p. ej. `feat` + `fix`, `docs` + `refactor`), divídelos con `git add` selectivo; `CHANGELOG.md` viaja en el último *commit* de la serie.
- `/commit` corre en la sesión principal, nunca en un subagente, para que el *trailer* acredite al modelo que hizo el trabajo.
- Política de Git del repositorio: leer una vez por sesión la sección de Git o de *commits* del `AGENTS.md` del repositorio. Las ramas, los *merge requests*, el *push* directo a `main` y quién autoriza una serie de *commits* los decide ese archivo: si ya lo resuelve, seguirlo sin advertir ni pedir confirmación; mencionar el flujo solo cuando un cambio contradice una regla escrita ahí, citándola.
- Archivos que mezclan grupos: cuando `/changelogger` reporta que un archivo lleva *hunks* de varias viñetas, preparar cada grupo por separado sin modo interactivo (`git hash-object -w` más `git update-index --cacheinfo` con la versión parcial calculada contra el archivo de trabajo), nunca con `git add -p`. La serie corre con `set -e`: si un paso falla, se detiene completa y no hay *push*.
- CRÍTICO: mensaje de *commit* SIEMPRE en inglés internacional (UK) con Conventional *Commits*; documentación en español mexicano.
- El *push* debe ser simple (`git push`) siempre que el repositorio se haya configurado inicialmente (ver «~/rules/rulesets/GIT.md», sección de configuración inicial).

Pasos:

0) Acción: validar que el repositorio esté configurado correctamente y mostrar la identidad activa antes de proceder.
   CONDICIÓN DE SESIÓN: si ya ejecutaste este paso con éxito en esta misma sesión de conversación, omítelo y continúa en el paso 1. No repitas la validación dentro de la misma sesión.
   Comandos obligatorios:

   - `git config --list | grep -iE "^(user\.(name|email)|core\.sshCommand|remote\.origin)"` (`-i` porque `git config --list` escribe las claves en minúsculas, `core.sshcommand`)
   - `git remote -v` para verificar las URL de los remotos
   - Mostrar la identidad activa en pantalla:

     ```bash
     echo "=== IDENTIDAD ACTIVA PARA ESTE COMMIT ==="
     echo "Email: $(git config user.email)"
     echo "Nombre: $(git config user.name)"
     echo "Llave SSH: $(git config core.sshCommand | grep -o '/[^ ]*' || echo 'predeterminada de ssh')"
     echo "Remoto: $(git remote get-url origin)"
     echo "============================================"
     ```

   Validaciones críticas:

   - Confirmar que existen `user.name`, `user.email`, `core.sshCommand` y `remote.origin`.
   - CRÍTICO: verificar que `remote.origin` usa SSH (`git@github.com` o `git@gitlab.com`), NO HTTPS.
   - CRÍTICO: confirmar que la identidad mostrada es la correcta para este repositorio (personal: `incognia@gmail.com` y `~/.ssh/incognia`; laboral: `ralvarez@kabatone.com` y `~/.ssh/kone`).
   - Si usa HTTPS o falta cualquier configuración: aplicar «~/rules/cot/git_init.md» ([./git_init.md](./git_init.md)) antes de continuar.
   - Si la identidad no es la esperada: pausar y revisar la configuración.

   Resultado: repositorio validado con SSH, identidad confirmada y listo para el *commit*.

1) Acción: revisar el estado del repositorio.
   Resultado: `git status --short` y `git --no-pager diff --stat` para entender qué cambió.
   Evaluación: determinar si los cambios son de un solo tipo (p. ej. solo `docs`) o mixtos (p. ej. `feat` + `fix`).
   Decisión: si son mixtos, planear aquí los grupos de archivos de cada *commit* atómico. El orden de los *commits* sigue las viñetas nuevas del día en `CHANGELOG.md` de abajo hacia arriba: el primer *commit* corresponde a la viñeta nueva de más abajo y el último, que lleva `CHANGELOG.md`, a la de hasta arriba. Así el orden cronológico inverso del CHANGELOG coincide con el historial de git.

2) Acción: validar la puerta de `CHANGELOG.md` antes del *staging*.
   Comandos obligatorios:

   - `git --no-pager diff --quiet -- CHANGELOG.md`
   - `git --no-pager diff --cached --quiet -- CHANGELOG.md`
   - `git ls-files --others --exclude-standard -- CHANGELOG.md` (archivo nuevo sin versionar, p. ej. el primer *commit* de un repositorio nuevo: `git diff` no lo ve)

   Decisión crítica:

   - Si **los dos primeros retornan 0 y el tercero no imprime nada**: no hay cambios en `CHANGELOG.md` (ni en *staging*, ni fuera de él, ni como archivo nuevo sin versionar) → **ABORTAR** el flujo y sugerir `/changelogger`.
   - Si **alguno de los dos primeros retorna 1 o el tercero imprime `CHANGELOG.md`**: `CHANGELOG.md` sí tiene cambios → continuar.

   Opcional, para trazabilidad: `git --no-pager diff -- CHANGELOG.md` y `git --no-pager diff --cached -- CHANGELOG.md`.
   Resultado: prerrequisito de CHANGELOG confirmado.

3) Acción: construir el mensaje detallado del *commit* en el archivo de mensaje de la sesión.
   Ruta: `python3 ~/rules/scripts/commit_trailer.py --message-file` imprime `<tmp>/<herramienta>-<id-de-sesión>-commit.txt`, propia de esta sesión, para que otra sesión que hace *commit* en paralelo no la pise; fuera de una sesión de agente, `mktemp "${TMPDIR:-/tmp}/commit-msg.XXXXXX"`. Nunca usar un archivo fijo compartido como `/tmp/commit-msg.txt`. Cada comando corre en un *shell* nuevo: recalcular `MSG` en el mismo comando que lo usa (la ruta es determinista) o escribirla literal. En adelante, `$MSG`.
   Resultado: crear `$MSG` con esta plantilla:

   ```text
   <tipo>[scope opcional]: <resumen en inglés>

   - detalle 1 en inglés
   - detalle 2 en inglés con posible continuación
     alineada con el texto de la viñeta
   - detalle 3 en inglés

   Co-Authored-By: <agente en turno> <identificador>
   ```

   Validaciones críticas:

   - Primera línea en inglés internacional (UK) usando Conventional *Commits*.
   - Cuerpo en viñetas con cambios concretos y sustantivos del trabajo.
   - NO incluir viñetas del tipo `update/edit CHANGELOG.md` (o equivalentes), porque `CHANGELOG.md` es una precondición validada por la puerta del paso 2.
   - La viñeta `-` inicia en columna 1 (sin espacios ni tabuladores previos).
   - Si una viñeta es larga, partirla a mano y alinear la continuación con dos espacios.
   - Una línea en blanco entre encabezado y cuerpo, y entre cuerpo y pie.
   - `Co-Authored-By` se resuelve con la sesión activa justo antes de **cada** *commit* (el modelo puede cambiar a media conversación); nunca está fijo en el texto. Formato común: `Co-Authored-By: [<Herramienta> ]<Modelo> (<esfuerzo>) <correo>`, por ejemplo `Claude Opus 5.5 (medium)`, `Codex GPT-6.1 Sol (high)`, `Copilot GPT-6 Luna (low)` o `Antigravity Gemini 3.8 Flash (high)`:
     1. En Claude Code, Codex, GitHub Copilot CLI o Antigravity CLI (`agy`), ejecutar `python3 ~/rules/scripts/commit_trailer.py` y usar su salida solo si termina con código 0. Si avisa que no hay esfuerzo disponible, el *trailer* con el modelo solo es válido.
     2. Si el *script* falla, usar la línea de atribución que proporcione la herramienta o el *harness* para la sesión (p. ej. la que inyecta Claude Code), en el formato común.
     3. Otras herramientas: construirlo con la identidad que reporta la propia sesión y el correo documentado (Anthropic `noreply@anthropic.com`, OpenAI `noreply@openai.com`, GitHub Copilot `223556219+Copilot@users.noreply.github.com`, Google Antigravity `noreply@antigravity.google`, Warp `oz-agent@warp.dev`; otra → `noreply@<dominio-de-la-herramienta>`).
     4. Si no se puede verificar el modelo, omitir el *trailer* y avisar al usuario; nunca adivinar.
     - Prohibido copiar nombre, modelo o esfuerzo de estas reglas, de un *commit* anterior, de otra sesión o de la configuración predeterminada.

4) Acción: punto de control obligatorio de idioma antes de `git commit -F`.
   Declaración obligatoria:

   - `⚠️ LANGUAGE CHECK: All commit messages must be in international English (UK) per the CRÍTICO language rule in ~/rules/cot/committing.md`

   Validación:

   - Mostrar y revisar el contenido de `$MSG` y confirmar inglés en asunto y cuerpo.
   - `$MSG` persiste entre *commits* e invocaciones de la misma sesión: reescribirlo completo (asunto incluido) para cada *commit* y comprobar con `git diff --cached --stat` que asunto y cuerpo describen exactamente lo que está en *staging*.
   - Confirmar la presencia de `Co-Authored-By` con el nombre real del agente o herramienta que ejecuta el *commit* (resuelto con `scripts/commit_trailer.py` o, si falla, con la atribución de la herramienta), no un ejemplo copiado de otra sesión.

   Resultado: mensaje validado en inglés internacional (UK) y listo para el *commit* no interactivo.

5) Acción: hacer *commits* atómicos según el análisis del paso 1, uno por grupo, con el archivo temporal del paso 3.
   - Cambios homogéneos (un solo tipo): `git add -A && git commit -F "$MSG"`.
   - Cambios mixtos: por cada grupo, `git add -- <archivos> && git commit -F "$MSG"`, reescribiendo `$MSG` y volviendo a ejecutar `scripts/commit_trailer.py` antes de cada uno.
   - `CHANGELOG.md` entra en el **último** *commit* de la serie, junto con los archivos de ese grupo. Los anteriores pasan la puerta porque `CHANGELOG.md` sigue con cambios pendientes (el *hook* `pre-commit` acepta ese caso).
   Resultado: un *commit* por cambio lógico y árbol de trabajo limpio.

6) Acción: *push* simple y limpieza.
   Resultado: `git push` y, después, `rm -f "$MSG"`.

7) Acción: verificación no interactiva.
   Resultado: `git --no-pager log --oneline -5` (últimos *commits* sin paginador).

Conclusión:

- Verifica que el *commit* aparece en `git --no-pager log --oneline -5`.
- CRÍTICO: la identidad mostrada en el paso 0 coincide con la esperada para este repositorio (correo y llave SSH correctos).
- Para evitar `quote>` y errores de escape, usa siempre `git commit -F "$MSG"`.
- Pista: si `git remote -v` muestra URL con `https://` en lugar de `git@`, la configuración es incorrecta y debe aplicarse git_init.
- Pista de cuentas múltiples: si el correo o la llave no coinciden con lo esperado, revisa la configuración del repositorio antes de proceder.
- Anti-patrones prohibidos (detener y pedir confirmación si aparece cualquiera):
  - Continuar a `git add`/`git commit` sin pasar la puerta de cambios de `CHANGELOG.md`.
  - Intentar editar `CHANGELOG.md` desde `/commit` en vez de ejecutar `/changelogger`.
  - Incluir en el cuerpo del *commit* una viñeta de edición o mantenimiento de `CHANGELOG.md` como detalle del cambio.
  - Hacer *commit* con mensaje en español o sin punto de control explícito de idioma.
  - Usar flujo interactivo (editor o paginador) en lugar de `git commit -F "$MSG"`.
  - Mezclar tipos de cambio sin relación en un mismo *commit*, o usar `git add .`/`git add -A` con cambios mezclados.
  - Incluir `CHANGELOG.md` antes del último *commit* de la serie.
  - Usar un archivo de mensaje fijo y compartido (`/tmp/commit-msg.txt`) en vez del de la sesión: otra sesión en paralelo puede pisarlo.
  - Mensaje rancio: reutilizar el asunto o el cuerpo que dejó en `$MSG` un *commit* o una invocación anterior sin cotejarlo con lo que está en *staging*.
- Referencias: «~/rules/rulesets/COMMITTING.md» ([../rulesets/COMMITTING.md](../rulesets/COMMITTING.md)), «~/rules/cot/changelog.md» ([./changelog.md](./changelog.md)), «~/rules/cot/git_init.md» ([./git_init.md](./git_init.md)), «~/rules/rulesets/GIT.md» ([../rulesets/GIT.md](../rulesets/GIT.md)), «~/rules/README.md» ([../README.md](../README.md)) y «~/rules/rulesets/LINGUISTICS.md» ([../rulesets/LINGUISTICS.md](../rulesets/LINGUISTICS.md)).
