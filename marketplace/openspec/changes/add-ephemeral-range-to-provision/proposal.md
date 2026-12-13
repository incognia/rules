# Proposal

## Why

Each machine type has one address range in the plugin's data file, and the form and the check
accept only octets from it. A platform often keeps a separate range for disposable test
machines of any type, and the infrastructure repository's own tools already accept it, but the
plugin refuses a desktop there because the octet is outside the desktop range. Short-lived
tests then either wait for a long-lived address or are created by hand, outside the checks.

## What Changes

- `plugin-provision` only; no other plugin changes.
- The data file can declare one ephemeral range shared by every machine type.
- The form offers its free octets after those of the type's own range, labelled as test
  machines to destroy when done, and never preselects them.
- The plan and the handover say the machine is ephemeral and how to destroy it, together with
  its state.
- The scan lists the machines alive in the ephemeral range, so none is forgotten.
- Naming, guest ids and both free checks are unchanged: an ephemeral machine is still
  `<prefix>-<octet>`.

## Out of scope

- Several platforms in one data file (another cluster, subnet, bridge or naming prefix): a
  separate change.
- Destroying ephemeral machines automatically or on a schedule.
- Different ranges per type within the ephemeral range: it is shared.

## Parameters

- `{EPHEMERAL_RANGE}` (new): octets reserved for disposable test machines of any type, or
  none. It is recorded in the parameter table of `bootstrap-skill-marketplace/design.md`.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `plugin-provision`: one requirement added (ephemeral range for test machines) and two
  modified (non-secret settings in a plugin data file, naming canon).

## Impact

- **Spec:** `plugin-provision` only.
- **Instance work:** the range in the data file, the scan, the form, the check, the plan and
  handover texts, tests and READMEs.
- **This repository:** the change stays proposed until an instance has built and proven it;
  then its requirements are folded into the `bootstrap-skill-marketplace` delta and the main
  spec in the same commit, and this change is archived.
