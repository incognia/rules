---
domain: workflow
task: inicializar repo con Git y SSH (sin HTTPS) siguiendo GIT.md
dificultad: baja
longitud_objetivo: corta
validacion: repo inicializado, identidad correcta, SSH forzado, remoto en SSH, llave comprobada en la forja del remoto y primer push exitoso
---
<!-- markdownlint-disable MD041 -->

Razonamiento:

- Evitar HTTPS y alias SSH; usar SSH con la llave adecuada por repositorio (`core.sshCommand`).
- Configurar identidad (`user.name`, `user.email`) según el contexto personal o laboral.
- Dejar la rama predeterminada como `main` (o la indicada) y el remoto `origin` en formato SSH.
- El *script* `~/rules/scripts/git-init-context.sh` hace todo esto y recibe los mismos argumentos que el *skill* `/git-init`: `<personal|laboral> [llave] [url_remota] [rama]`.
- Referencia principal: «~/rules/rulesets/GIT.md» (sección «Configuración inicial y SSH por contexto»).

Pasos (opción recomendada: *script* no interactivo):

1) Acción: ubicarse en la raíz del repositorio, o en la carpeta vacía que se va a inicializar.
   Resultado: el *script* ejecuta `git init` si la carpeta todavía no es un repositorio, y se niega a correr desde una subcarpeta.
2) Acción: ejecutar el *script* con argumentos.
   Resultado:
   - Personal: `bash ~/rules/scripts/git-init-context.sh personal incognia git@github.com:incognia/REPO.git main`
   - Laboral: `bash ~/rules/scripts/git-init-context.sh laboral kone git@gitlab.com:incogniadev/REPO.git main`
   - Llave predeterminada: `incognia` (personal) o `kone` (laboral); rama predeterminada: `main`; la URL remota es opcional y debe ser SSH (`git@…` o `ssh://…`).
   Nota: sin argumentos el *script* es interactivo; un agente siempre debe pasarle al menos el contexto.
3) Acción: revisar el bloque `=== CONFIGURATION ===` que imprime el *script*.
   Resultado: identidad, `core.sshCommand`, remoto y rama correctos.
3b) Acción: revisar el bloque `=== KEY CHECK ===`, que aparece cuando hay `origin`.
   El *script* ofrece solo esa llave a la forja del remoto (`ssh -T`, sin `~/.ssh/config` ni agente, con el usuario, el *host* y el puerto de la URL) y prueba `git ls-remote origin HEAD`.
   - `Result: OK`: continuar. Si `Access:` dice que `origin` todavía no responde, avisarlo: el repositorio puede no existir aún, estar vacío o la cuenta no tener acceso.
   - Código de salida 3: la llave no existe, no autentica en esa forja o pertenece a otra cuenta que la del contexto. Listar `ls ~/.ssh/*.pub`, preguntar cuál usar y repetir; nunca adivinar.
   - Si ninguna llave funciona y el usuario acepta: `bash ~/rules/scripts/git-init-context.sh --new-key <personal|laboral> <nombre> <host de la forja>` crea una llave ed25519, se niega a reutilizar un nombre y muestra solo la llave pública y la página de la forja donde se registra. Esperar a que el usuario confirme el registro y repetir el paso 2 con esa llave; detenerse tras tres comprobaciones fallidas.
   - Línea `Advice:` (llave RSA, ECDSA o DSA que sí funciona): recomendar una vez cambiarla por una ed25519 y ofrecer crearla, sin bloquear; la llave vieja nunca se borra.
   Resultado: la llave configurada autentica en la forja del remoto con la cuenta esperada.
4) Acción: primer *commit* no interactivo, siguiendo el flujo normal.
   Resultado: crear `CHANGELOG.md` con `/changelogger` y después aplicar `/commit` (o «~/rules/cot/committing.md»), que construye el archivo de mensaje de la sesión (`$MSG`, de `scripts/commit_trailer.py --message-file`) y hace `git commit -F "$MSG"`.
5) Acción: primer *push* con *upstream*.
   Resultado: `git push -u origin main` (o la rama elegida).

Pasos (alternativa manual, si no usas el *script*):

1) `git init`
2) Elegir contexto y configurar identidad y SSH:
   - Personal:
     - `git config user.name  "Rodrigo Álvarez"`
     - `git config user.email "incognia@gmail.com"`
     - `git config core.sshCommand "ssh -i ~/.ssh/incognia -o IdentitiesOnly=yes"`
   - Laboral (Kabat One):
     - `git config user.name  "Rodrigo Álvarez"`
     - `git config user.email "ralvarez@kabatone.com"`
     - `git config core.sshCommand "ssh -i ~/.ssh/kone -o IdentitiesOnly=yes"`
3) Configurar el remoto en SSH y verificar con `git remote -v`:
   - GitHub personal: `git remote add origin git@github.com:incognia/REPO.git`
   - GitHub laboral: `git remote add origin git@github.com:incogniadev/REPO.git`
   - GitLab personal: `git remote add origin git@gitlab.com:incognia/REPO.git`
   - GitLab laboral: `git remote add origin git@gitlab.com:incogniadev/REPO.git`
4) Definir la rama predeterminada: `git symbolic-ref HEAD refs/heads/main` si aún no hay *commits*, o `git branch -M main` si ya los hay.
5) *Commit* y primer *push* como en los pasos 4 y 5 de la opción recomendada.

Conclusión:

- Tras la configuración inicial, el flujo diario usa *push* simple: `git push`.
- Referencias: «~/rules/rulesets/GIT.md» ([../rulesets/GIT.md](../rulesets/GIT.md)) y «~/rules/rulesets/COMMITTING.md» ([../rulesets/COMMITTING.md](../rulesets/COMMITTING.md)).
