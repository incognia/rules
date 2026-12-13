# Tasks

## 1. git plugin: scanner

- [ ] 1.1 Pin `{GITLEAKS_VERSION}` and `{GITLEAKS_IMAGE}` in a plugin data file
- [ ] 1.2 Run gitleaks from the binary when its version matches, otherwise from the image with `{ENV_PREFIX}CONTAINER_ENGINE` (Podman by default, Docker as the alternative), and fail closed with install instructions when neither is available
- [ ] 1.3 Build the exclusions from the repository's ignore file: read each exception's expiry from its fixed marker, drop and report the expired ones (end of the day in `{EXCEPTIONS_TZ}`) and those without a marker, ignore inline `gitleaks:allow`, match a short fingerprint (file, rule, line) against staged changes and the history, and a long one (commit, file, rule, line) only against that commit

## 2. git plugin: commit check

- [ ] 2.1 Scan the staged changes in the commit check before the foreign lines check, also when there is no ledger, with new exit codes for a finding and for an unavailable scanner
- [ ] 2.2 Report rule, file and line of each finding, never the value; the user's acceptance of a file does not cover a secret
- [ ] 2.3 Handle both exit codes in `/git:commit`: stop, never retry with another flag, and ask the user to remove and rotate the value or to request a signed exception

## 3. git plugin: pushes

- [ ] 3.1 In the hook that runs before a tool, recognise a shell command that pushes and scan the commits it would send that no remote has; block the command on a finding or an unavailable scanner, whatever flags it carries
- [ ] 3.2 Install a `pre-push` hook from `/git:init`, honouring `core.hooksPath`, marked as the plugin's, running the installed plugin version, and never replacing a hook it did not write
- [ ] 3.3 Show in `/git:init` whether the hook is installed and whether gitleaks is available

## 4. git plugin: tests and documentation

- [ ] 4.1 Tests: staged secret, inline allow, signed exclusion, expired exclusion, no ledger, scanner missing, wrong binary version with an image fallback, agent push with a secret in an earlier commit, push with nothing new, foreign hook kept, hook after a plugin update
- [ ] 4.2 Document the exit codes and the layers in the plugin README and its translations
- [ ] 4.3 Once an instance has tried it on two machines, fold these requirements into the `bootstrap-skill-marketplace` delta and the main `plugin-git` spec of the origin, and archive this change
