# Proposal

## Why

The per-session edit ledger is keyed by the repository's top-level directory and finds the
repositories a shell command may change from the paths written in it. A linked worktree has
its own top-level directory, and a path kept in a shell variable is not written in the
command, so the session's own edits there were never recorded. The foreign lines check then
reported the session's own files as written by someone else, which reads as a conflict
between sessions when there is none.

## What Changes

- `plugin-git` only; no other plugin changes.
- The ledger watches every worktree of a repository it already watches, and registers a
  worktree as soon as a shell command creates it.
- Variables assigned in the same shell command, and the home directory, are resolved before
  the command's paths are looked up; a value computed by a command substitution is not
  guessed.
- The check tells a foreign file (another session's ledger holds it, or its lines were
  already uncommitted or changed by someone else) from one that no ledger ever saw. The
  latter still blocks the commit, with its own label and exit code and a message that names
  its likely cause and asks the user before accepting it.

## Parameters

None.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `plugin-git`: two requirements modified (per-session edit ledger, foreign lines never
  reach a commit).

## Impact

- **Spec:** `plugin-git` only.
- **Instance code:** the commit guard script, the commit skill and the plugin README.
- **This repository:** the change stays proposed until an instance has built and proven it;
  then its requirements are folded into the `bootstrap-skill-marketplace` delta and the main
  spec in the same commit, and this change is archived.
