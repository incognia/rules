# Proposal

## Why

A secret is found today only after the push, by the forge's CI, when the value is already on
the server and the only remedy is to rotate it. Server-side push protection by content needs a
forge plan many organisations lack, and the server rule they do have matches file names, not
content. The block has to happen on the committer's machine, before the push, with the same
scanner and rules as CI, and a false positive needs one signed path out instead of an inline
comment anyone can add.

## What Changes

- `plugin-git` only; no other plugin changes.
- `/git:commit`'s check scans the staged changes with gitleaks at the version the instance
  pins, before the foreign lines check, and blocks on a finding with its own exit code. It
  never prints the value, and the user's explicit acceptance of a file does not cover a
  secret.
- Gitleaks runs from its binary when the version matches, otherwise from the pinned image
  with the container engine; with neither, the check fails closed with its own exit code.
- A shell command of an agent session that pushes is blocked when the commits it would send
  carry a secret.
- `/git:init` installs a `pre-push` hook with the same scan for commits made by hand. It never
  replaces a hook it did not write.
- Only signed, unexpired exclusions apply, taken from an ignore file generated from the
  instance's source of signed exceptions. Inline `gitleaks:allow` comments are ignored.

## Out of scope

- Generating or signing the exceptions: that belongs to `{SECRET_EXCEPTIONS}`.
- Scanning a repository's whole history: done once per repository, not on every push.
- Server-side push rules and CI scans: they stay as further layers, outside the plugin.
- Secrets in commit messages: gitleaks scans file changes only.
- `git push --no-verify` by hand: Git skips the hook by design; CI remains the last net.

## Parameters

- `{GITLEAKS_VERSION}` (new): exact gitleaks version, the same in local scans and in CI.
- `{GITLEAKS_IMAGE}` (new): gitleaks image pinned by digest, at that version.
- `{SECRET_EXCEPTIONS}` (new): where signed secret exceptions live and how a repository's
  ignore file is generated from them; an instance may define none, and then no exclusion
  applies.
- `{EXCEPTIONS_TZ}` (new): time zone whose calendar day ends an exception's expiry date, as a
  full POSIX `TZ` string like `{LOCAL_TZ}`, never an IANA name.
- `{ENV_PREFIX}` (existing): `{ENV_PREFIX}CONTAINER_ENGINE` picks the container engine.

The four new ones are recorded in the parameter table of `bootstrap-skill-marketplace/design.md`.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `plugin-git`: five requirements added (secrets never reach a commit, pinned scanner that
  fails closed, agent pushes are scanned, pre-push hook for commits made by hand, exclusions
  only from signed exceptions) and one modified (per-session edit ledger, so the push scan
  may block a tool).

## Impact

- **Spec:** `plugin-git` only.
- **Instance work:** the scanner data file, the scan in the check and in the push hook, the
  hook installed by `/git:init`, two new exit codes, tests and READMEs.
- **This repository:** the change stays proposed until an instance has built and proven it;
  then its requirements are folded into the `bootstrap-skill-marketplace` delta and the main
  spec in the same commit, and this change is archived.
