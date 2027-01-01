# Proposal

## Why

The last tag, `v0.2.0`, still carries CI templates that download their tools, and it is the
one a new marketplace is told to start from. Before `v0.3.0` can replace it, `main` needs a
few corrections, one of them to a rule added by the previous change: it made OpenSpec
mandatory in every marketplace, while the lessons in `marketplace/APRENDIZAJES.md` leave a
personal one without it by default.

## What Changes

- **OpenSpec by project mode** (repository). Mandatory in `corporate` mode; in `personal`
  mode, only if its owner adopts it. The first steps of the README and the kit's `AGENTS.md`
  tell the two apart.
- **`{ORIGIN_URL}`**, a new parameter with the address of the origin repository, so a fork can
  be the origin without editing the recipe in several places.
- **Language of a regional changelog.** The table of decision D12 says `{REGION_LANGUAGE}`
  while the `plugin-git` spec says the repository's primary language, with
  `{REGION_LANGUAGE}` as the last resort. The design is corrected to match the spec.
- **GitHub actions pinned by commit** in the kit's two workflows, with the version in a
  comment, and a check in `scripts/check-kit-ci.sh` that rejects a tag.
- **Requirements of the first steps.** The README states the Node.js version OpenSpec 2.4.2
  needs: 22.20 or later.
- **A notice of what is still to be redesigned**, in `marketplace/README.md`, with a link to
  `APRENDIZAJES.md`, which nothing links today.

No plugin is added or altered: the correction for `git` is in the design, not in its spec. One
parameter is introduced: `{ORIGIN_URL}`.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `marketplace-repository`: two requirements modified (Changes are worked through OpenSpec;
  Dedicated marketplace repository) and one added (External CI actions are pinned by commit).

## Impact

- `marketplace/README.md`, `marketplace/kit/README.md`, `marketplace/kit/skeleton/`
  (`AGENTS.md`, `CONTRIBUTING.md`) and `marketplace/kit/ci/` (`github.yaml`,
  `github-image.yaml`).
- `scripts/check-kit-ci.sh` and its tests; `scripts/check-marketplace.sh`, only the name of a step.
- `marketplace/openspec/`: the main `marketplace-repository` spec and, in
  `bootstrap-skill-marketplace`, the same text in its delta, plus `proposal.md`, `design.md`
  and `tasks.md`.
- Existing marketplaces are not touched.

## Out of scope

- The redesign `APRENDIZAJES.md` asks for: finished plugins in the kit, a script that builds
  the marketplace, and a personal mode without CI or tests by default.
- The control plane contract that `plugin-provision` needs, which only affects an instance
  that chooses that optional plugin.
- The workflows of this repository, which still take actions by tag and install their tools.
- Publishing `v0.3.0`: it is done afterwards with `/release`, on its own approval.
