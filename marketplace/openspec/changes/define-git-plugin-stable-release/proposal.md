# Proposal

## Why

The `git` plugin is the one every instance installs, and other plugins, agent sessions and
orchestrators already depend on its skills, its scripts' flags and output, and its exit codes.
It is still below 1.0.0, so any minor release may change them. The specification does not say
what makes the plugin stable, so 1.0.0 would be a date rather than a decision, and nothing says
how a stable interface may change afterwards.

## What Changes

- `plugin-git` only; no other plugin changes.
- A stable release gate: the plugin reaches 1.0.0 only when every criterion holds, each with
  recorded evidence.
- The criteria: a documented script interface with exit codes; tests for every documented exit
  code and every ledger case, run in CI; end-to-end try-outs on every kind of machine the
  instance supports, with users of every team, on both forges and with more than one
  orchestrator; README translations checked in CI.
- A deprecation policy that applies from 1.0.0 on.

## Out of scope for 1.0.0

- A ledger for agent tools without plugin hooks: there the check stays unavailable and the
  staged diff is reviewed by hand, as today.
- Telling apart two writers that change the same file during one shell command: a known limit
  of attributing shell edits, documented, not removed.
- Parallel hooks without file locks (platforms without `flock`): documented as a possible race.
- Forges other than GitLab and GitHub, commit signing, and merging, approving or auto-merging
  requests from the skills.
- Skills or plugins added after 1.0.0: they follow the deprecation policy, but do not delay it.

## Parameters

None new.

- `{TEAMS}` (existing): every team takes part in the try-outs of a `corporate` instance; a
  `personal` instance tries the daily flow with its one owner.
- `{GIT_HOST}` (existing): both forges are tried whatever its value, because `/git:init`,
  `/git:mr` and `/git:release` support both.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `plugin-git`: five requirements added (stable release gate, documented script interface,
  tests for every exit code and ledger case, try-outs before 1.0.0, deprecation policy).

## Impact

- **Spec:** `plugin-git` only.
- **Instance work:** the missing tests, the README check in CI, the try-outs and a release
  checklist.
- **This repository:** the change stays proposed until an instance has released 1.0.0; then
  its requirements are folded into the `bootstrap-skill-marketplace` delta and the main spec
  in the same commit, and this change is archived.
