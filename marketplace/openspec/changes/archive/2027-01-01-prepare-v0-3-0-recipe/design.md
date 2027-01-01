# Design

## Context

See proposal.md for the motivation. What shapes the approach:

- `scripts/check-marketplace.sh` requires the main specs to equal the archived bootstrap
  change, so each requirement is edited in both places in the same commit.
- `scripts/check-kit-ci.sh` reads only the two check templates. The workflow that builds the
  image also uses an action, but it is allowed to download, so the rules differ per file.
- A new instance is built from an OpenSpec change in either mode: the CLI is needed to start,
  even where the workflow is not adopted afterwards.

## Goals / Non-Goals

**Goals:**

- A `main` that can be tagged as `v0.3.0` without contradicting its own lessons.

**Non-Goals:**

- Starting the redesign, or lightening the rest of `personal` mode.

## Decisions

### Two ways of setting OpenSpec up, one per mode

The README keeps the three commands of the previous change for `corporate`, and gives
`openspec init --tools none .` for `personal`, which installs no skill and changes no personal
setting. The kit has a single `AGENTS.md`: its section on OpenSpec opens by saying that a
`personal` instance that does not adopt the workflow deletes it, and task 2.4 repeats it.
*Alternative:* two skeletons, one per mode; rejected here, because the redesign decides what
the personal kit carries.

### `{ORIGIN_URL}` with a default

| Parameter | Meaning | Example |
|-----------|---------|---------|
| `{ORIGIN_URL}` | HTTPS address of the repository the instance starts from: the public `rules` repository or a fork of it | `https://github.com/incognia/rules` |

The table of the bootstrap design holds the address; the rest of the bootstrap and the kit name
the parameter. `marketplace/README.md` states the address once, because a reader who has not
copied anything yet needs a command that works.

### The spec decides the changelog language

The table of D12 and the row of `{REGION_LANGUAGE}` take the spec's rule: the repository's
primary language, and `{REGION_LANGUAGE}` when nothing in the repository shows one. The
marketplace's own changelog keeps `{REGION_LANGUAGE}`. *Alternative:* change the spec to match
the table; rejected, because it would put Spanish entries in repositories written in English.

### Actions by hash, checked in every GitHub file

`actions/checkout` is pinned to `3d3c42e5aac5ba805825da76410c181273ba90b1`, which is v7.0.1
according to the action's own repository on 31 December 2026. The check gains a rule for
`uses:` lines, applied to the check templates and to `github-image.yaml`; the rule on downloads
still skips the latter. Local actions (`./`) are exempt and container actions (`docker://`)
need a digest. Once copied into an instance's `.github/workflows/`, Dependabot can raise the
hash; the kit's own files are raised by hand.

## Risks / Trade-offs

- [A pinned hash goes stale in the kit] → review it when tagging a release of this repository.
- [A personal instance leaves the OpenSpec section in place] → the section itself says when to
  delete it, and so does the task.
- [The previous change is already in `main`, though in no tag] → the notes of `v0.3.0` describe
  only the final rule.
- [The kit's workflows are not run again with the hash] → it is the commit the tag `v7` points
  to on 31 December 2026, so the code is the one that tag gives today.
