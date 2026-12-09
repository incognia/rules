---
name: git-init
description: "Initialise a git repository with identity, an SSH-only remote and an SSH key checked against the remote's forge (creating an ed25519 key when none works). Usage: /git-init <personal|laboral> <key_name> <remote_url> <branch>"
---

# Git init with SSH and identity

## Arguments

Same arguments, in the same order, as `~/rules/scripts/git-init-context.sh`:

- **Context**: $0 (`personal` or `laboral`) — required
- **Key name**: $1 (SSH key in `~/.ssh/`; default `incognia` for personal, `kone` for laboral; a value containing `/` is used as a path)
- **Remote URL**: $2 (SSH URL such as `git@github.com:incognia/repo.git` or `ssh://…`; optional, HTTPS is rejected)
- **Branch**: $3 (default branch; default `main`)

## Instructions

1. **Read the full CoT**: Load and follow `~/rules/cot/git_init.md` from line 1 to end
2. **Context guard**: if $0 is missing, ask the user for the context (`personal` or `laboral`) and the remote URL; never run the script without arguments from an agent, because without arguments it becomes interactive.
3. **Run the script non-interactively** from the repository root (or from the empty directory to initialise; the script runs `git init` when needed):

   ```bash
   bash ~/rules/scripts/git-init-context.sh "$0" "$1" "$2" "$3"
   ```

   Omit trailing arguments that were not given; the script applies the defaults above. It configures `user.name`, `user.email`, `core.sshCommand` with the key, the default branch and `origin`, prints a configuration block and then, when there is an `origin`, a key check block.
4. **Read the key check**: the script offers only that key to the forge of the remote (`ssh -T`, ignoring `~/.ssh/config` and the agent, with the SSH user, host and port of the remote URL) and tests `git ls-remote origin HEAD`.
   - `Result: OK` → go on. If `Access:` says origin does not answer yet, tell the user: the repository may not exist yet, be empty, or the account may lack access.
   - Exit code `3` → the key does not exist, does not authenticate on that forge, or belongs to another account than the context expects. List the keys with `ls ~/.ssh/*.pub`, ask the user which one to use and run the script again with it; never guess. If none works, offer to create one (step 5).
   - An `Advice:` line (RSA, ECDSA or DSA key that works) → say once that an ed25519 key is recommended and offer to create it; go on whatever the answer, and never delete the old key.
5. **Create a key only when the user agrees**: `bash ~/rules/scripts/git-init-context.sh --new-key "$0" <key_name> <forge_host>` makes an ed25519 key, refuses an existing name and prints only the public key and the forge page to register it. Show that public key (never the private one), wait until the user confirms it is registered, and run step 3 again with the new key name; stop after three failed checks and explain the likely causes.
6. **Confirm**: verify in the printed block that the identity matches the context and the remote uses SSH (`git@` or `ssh://`), not HTTPS.

## Examples

- `/git-init personal incognia git@github.com:incognia/myproject.git main`
- `/git-init laboral kone git@gitlab.com:incogniadev/project.git main`
- `/git-init personal` — uses the default key and branch, and asks for the remote URL

## References

- Detailed CoT: `~/rules/cot/git_init.md`
- Rules: `~/rules/rulesets/GIT.md`
- Script: `~/rules/scripts/git-init-context.sh`
