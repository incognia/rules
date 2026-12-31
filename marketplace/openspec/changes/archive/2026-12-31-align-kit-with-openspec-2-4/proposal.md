# Proposal

## Why

The recipe has fallen behind in three places. The pinned OpenSpec CLI (1.16.1) cannot be
raised: newer versions write one more blank line when they archive, so
`scripts/check-marketplace.sh` finds every main spec different and the CI fails. The `git`
plugin's request descriptions have no fixed shape, so whoever merges may not learn what the
merge sets off. And the starter kit tells a new marketplace to install OpenSpec without its
skills, and its `AGENTS.md` never says how a change is worked.

## What Changes

- **OpenSpec 2.4.2.** Raise the version pinned in `package.json` and add the blank line to the
  eight main specs in the same change. No requirement changes with it.
- **Five fixed sections in the request description** (`git` plugin): what it does and why, the
  changes, what happens on merge, the validation, and the risk with the way to revert. A
  section with nothing to say keeps its title and says so in one line.
- **OpenSpec's skills in every marketplace** (repository): changes are worked through
  propose, apply, verify and archive. The kit's `AGENTS.md` and `CONTRIBUTING.md` say so, and
  the first steps install those skills in the repository, including the one that verifies,
  which OpenSpec does not install by default.

The plugin altered is `git`; no plugin is added. No parameter is introduced.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `plugin-git`: one requirement modified (Request content from real changes) and one added
  (Fixed sections in the request description).
- `marketplace-repository`: one requirement added (Changes are worked through OpenSpec).

## Impact

- `package.json` and `package-lock.json`: OpenSpec 2.4.2. Merging it makes the open
  Dependabot request for that version unnecessary.
- `marketplace/openspec/specs/`: the eight main specs gain a blank line; two of them also gain
  the requirements above, written equally in the delta specs of `bootstrap-skill-marketplace`.
- `marketplace/openspec/changes/bootstrap-skill-marketplace/`: `design.md` and `tasks.md`.
- `marketplace/kit/skeleton/` (`AGENTS.md`, `CONTRIBUTING.md`), `marketplace/kit/README.md`
  and `marketplace/README.md`.
- Existing marketplaces are not touched: each one decides whether to adopt this.

## Out of scope

- The personal `/mr` skill of this repository, which is not part of the recipe.
- The CI of this repository, which still installs its tools on every run.
- Checking the five sections in CI or in `/git:pr-check`.
