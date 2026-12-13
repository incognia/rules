# Tasks

## 1. git plugin: scanner

- [ ] 1.1 Pin `{GITLEAKS_VERSION}` and `{GITLEAKS_IMAGE}` in a plugin data file
- [ ] 1.2 Run gitleaks from the binary when its version matches, otherwise from the image with `{ENV_PREFIX}CONTAINER_ENGINE` (Podman by default, Docker as the alternative) and, if that engine fails, with the other one; with no working scanner, warn with install instructions and let the commit or push go on
- [ ] 1.3 Build the exclusions from the repository's ignore file: read each exception's expiry from its fixed marker, drop and report the expired ones (end of the day in `{EXCEPTIONS_TZ}`) and those without a marker, ignore inline `gitleaks:allow`, match a short fingerprint (file, rule, line) against staged changes and the history, and a long one (commit, file, rule, line) only against that commit
- [ ] 1.4 Skip the scan, and say so, when `{ENV_PREFIX}SECRET_SCAN` is `off` in the environment

## 2. git plugin: commit check

- [ ] 2.1 Scan the staged changes in the commit check before the foreign lines check, also when there is no ledger; warn on a finding and go on, or exit with a new code when the repository's strict mode is on
- [ ] 2.2 Report rule, file and line of each finding, never the value; in strict mode the user's acceptance of a file does not cover a secret
- [ ] 2.3 In `/git:commit`, pass the warning on and tell the user to remove and rotate the value or to request a signed exception; in strict mode stop and never retry with another flag

## 3. git plugin: pushes

- [ ] 3.1 In the hook that runs before a tool, recognise a shell command that pushes and scan the commits it would send that no remote has; block the command on a finding whatever flags it carries, and only warn when nothing could be scanned
- [ ] 3.2 Read `{ENV_PREFIX}SECRET_SCAN` in that hook only from the environment of its own process, never from the text of the command
- [ ] 3.3 Ask in `/git:init` whether to install a `pre-push` hook and whether to turn strict mode on for the repository; install the hook honouring `core.hooksPath`, marked as the plugin's, running the installed plugin version, warning by default and rejecting in strict mode, and never replacing a hook it did not write
- [ ] 3.4 Show in `/git:init` whether the hook is installed, whether strict mode is on and whether gitleaks is available

## 4. git plugin: tests and documentation

- [ ] 4.1 Tests: staged secret with and without strict mode, inline allow, signed exclusion, expired exclusion, exception without a marker, no ledger, scanner missing, wrong binary version with an image fallback, chosen engine failing, agent push with a secret in an earlier commit, agent push with the variable written in the command, scan switched off by the environment, push with nothing new, hook declined, foreign hook kept, hook after a plugin update
- [ ] 4.2 Document the exit code, strict mode, the variable and the layers in the plugin README and its translations
- [ ] 4.3 Once an instance has tried it on two machines, fold these requirements into the `bootstrap-skill-marketplace` delta and the main `plugin-git` spec of the origin, and archive this change
