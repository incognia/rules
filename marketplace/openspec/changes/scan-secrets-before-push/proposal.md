# Proposal

## Why

A secret is found today only after the push, by the forge's CI, when the value is already on
the server and the only remedy is to rotate it. Server-side push protection by content needs a
forge plan many organisations lack, and the server rule they do have matches file names, not
content. The committer should learn about it on their own machine, before the push, from the
same scanner and rules as CI. The aim is to make a clean commit easier, not to put new
prerequisites in front of every commit: a person is warned and decides, and only an agent,
which pushes without anyone reading the warning, is stopped.

## What Changes

- `plugin-git` only; no other plugin changes.
- `/git:commit`'s check scans the staged changes with gitleaks at the version the instance
  pins, before the foreign lines check. On a finding it warns with the rule, file and line,
  never the value, and the commit goes on.
- An optional strict mode per repository turns that warning, and the one of the `pre-push`
  hook, into a block.
- A shell command of an agent session that pushes is blocked when the commits it would send
  carry a secret. It is the only block by default.
- Gitleaks runs from its binary when the version matches, otherwise from the pinned image
  with the chosen container engine and, if it fails, with the other one. With no working
  scanner the plugin warns and the commit or push goes on: the scanner is never a
  prerequisite.
- `/git:init` asks whether to install a `pre-push` hook with the same scan for commits made
  by hand, and whether to turn strict mode on. It never replaces a hook it did not write.
- `{ENV_PREFIX}SECRET_SCAN=off` in the environment switches the scan off. The hook that
  guards an agent's pushes reads it from its own process, so an agent cannot switch the scan
  off by writing the variable in its command.
- Only signed, unexpired exclusions apply, taken from an ignore file generated from the
  instance's source of signed exceptions. Inline `gitleaks:allow` comments are ignored.

## Out of scope

- Generating or signing the exceptions: that belongs to `{SECRET_EXCEPTIONS}`.
- Scanning a repository's whole history: done once per repository, not on every push.
- Server-side push rules and CI scans: they stay as further layers, outside the plugin, and
  are the net for whatever a warning lets through.
- Secrets in commit messages: gitleaks scans file changes only.
- `git push --no-verify` by hand: Git skips the hook by design.

## Parameters

- `{GITLEAKS_VERSION}` (new): exact gitleaks version, the same in local scans and in CI.
- `{GITLEAKS_IMAGE}` (new): gitleaks image pinned by digest, at that version.
- `{SECRET_EXCEPTIONS}` (new): where signed secret exceptions live and how a repository's
  ignore file is generated from them; an instance may define none, and then no exclusion
  applies.
- `{EXCEPTIONS_TZ}` (new): time zone whose calendar day ends an exception's expiry date, as a
  full POSIX `TZ` string like `{LOCAL_TZ}`, never an IANA name.
- `{ENV_PREFIX}` (existing): `{ENV_PREFIX}CONTAINER_ENGINE` picks the container engine and
  `{ENV_PREFIX}SECRET_SCAN` switches the scan off.

The four new ones are recorded in the parameter table of `bootstrap-skill-marketplace/design.md`.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `plugin-git`: six requirements added (secrets are reported before a commit, pinned scanner
  that is never a prerequisite, agent pushes with a secret are blocked, optional pre-push
  hook for commits made by hand, scan switched off by the environment, exclusions only from
  signed exceptions) and one modified (per-session edit ledger, so the push scan may block a
  tool).

## Impact

- **Spec:** `plugin-git` only.
- **Instance work:** the scanner data file, the scan in the check and in the push hook, the
  questions and the hook of `/git:init`, strict mode, one new exit code, tests and READMEs.
- **This repository:** the change stays proposed until an instance has built and proven it;
  then its requirements are folded into the `bootstrap-skill-marketplace` delta and the main
  spec in the same commit, and this change is archived.
