# Proposal

## Why

The `provision` plugin was specified for standalone hypervisor hosts: one host per address,
a guest id equal to the octet, a template on every host and one storage name everywhere. An
instance may instead run its machines on a hypervisor cluster that it shares with other
teams: guest ids are unique across the cluster and may follow a reserved series, the
template lives once on shared storage and is cloned to any node, each node has its own local
storage, and some nodes should be avoided. The specification cannot express that today.

## What Changes

- `plugin-provision` only; no other plugin changes.
- The data file describes either standalone hosts or one cluster: its nodes, the node that
  holds each template, the shared storage of the templates and each node's local storage.
- The naming canon takes a guest id pattern instead of "guest id equal to the octet".
- The scan reads capacity per node from the cluster API in one read-only call, and guest ids
  from the whole cluster, including other teams' guests.
- Free addresses come from the infrastructure repository's own helper when it offers one,
  instead of the plugin's own ARP check.
- The form offers nodes, flags and places last the nodes not recommended, and never
  preselects one.

## Parameters

- `{GUEST_ID_PATTERN}` (new): how a guest id is built from the octet, for example the octet
  itself or a reserved series prefix followed by the octet in three digits.
- `{HYPERVISOR}` (meaning widened): standalone hosts or one cluster.

Both are recorded in the parameter table of `bootstrap-skill-marketplace/design.md`.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `plugin-provision`: five requirements modified (non-secret settings, naming canon,
  read-only capacity scan, free means free twice, form limited to what fits) and one added
  (free addresses from the infrastructure repository).

## Impact

- **Spec:** `plugin-provision` only.
- **Instance code:** the plugin's data file, scan and form helper; the skills and README.
- **This repository:** the change stays proposed until an instance has built and proven it;
  then its requirements are folded into the `bootstrap-skill-marketplace` delta and the main
  spec in the same commit, and this change is archived.
