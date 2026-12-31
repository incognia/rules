# Design

## Context

See proposal.md for the motivation. What shapes the approach:

- `scripts/check-marketplace.sh` archives `bootstrap-skill-marketplace` in a temporary copy
  with the pinned CLI and requires the result to equal `openspec/specs/` byte for byte.
- With OpenSpec 2.3.0 (tried locally) and 2.4.2 (the CI of the Dependabot request) the only
  difference in the eight specs is one blank line after `## Purpose`. Version 1.16.1 does not
  write it, so the version and the specs have to change together.
- `openspec init` with its default profile installs neither the verification skill nor, unless
  asked, anything in the repository: the skills go to the home folder of whoever runs it.
  Tried with 2.3.0 in an isolated home folder.

## Goals / Non-Goals

**Goals:**

- One commit in which the CI passes with the new CLI.
- A new marketplace whose agents find the whole OpenSpec workflow on cloning it.

**Non-Goals:**

- Making the check tolerant of blank lines.
- Supporting several OpenSpec versions at once.

## Decisions

### The blank line goes into the specs, not into the check

The check stays exact. *Alternative:* `diff -B`, which would accept both versions; rejected,
because it would also hide real differences in layout, and the pinned version already decides
the format.

### The version is raised here, not by merging the Dependabot request

Its branch cannot pass without the specs, and the specs cannot pass without the new version.
Dependabot closes its request once `main` has that version. Version 2.5.0 already exists; this
change stays with 2.4.2, the one whose archive output has been seen in this repository's CI.

### Skills in the repository, with an explicit list

The first steps of the README become:

```bash
openspec config set profile custom
```

```bash
openspec config set workflows '["propose","explore","apply","update","sync","archive","verify"]'
```

```bash
openspec init --tools claude --scope project .
```

The first two change the OpenSpec settings of whoever runs them, on that machine, and the
README says so. `--scope project` leaves the skills in `.agents/skills/` and `.claude/skills/`,
to be committed with the skeleton. *Alternative:* skills in each home folder; rejected, because
every contributor would have to repeat the set-up and could have another version.

### Section titles

They are recorded in the design of `bootstrap-skill-marketplace`, next to the origin of
`/git:mr`. An instance translates them once into `{REGION_LANGUAGE}`.

| Order | English title | What it carries |
|-------|---------------|-----------------|
| 1 | What it does and why | The change in one or two sentences, and its reason |
| 2 | Changes | Bullets traceable to the changelog or the commits |
| 3 | On merge | What runs, what is interrupted, what is left pending and what whoever merges has to do |
| 4 | Validation | Only the checks that ran and, apart, what was not tested |
| 5 | Risk and how to revert | What can go wrong, and the way back |

### Parameters and origin of the skills

No parameter is added. `/git:mr` keeps its origin, `.agents/skills/mr/`; the five sections are
new and come from the reference instance. OpenSpec's skills come from its own CLI and are not
copied from this repository.

## Risks / Trade-offs

- [2.4.2 changes something else that the CI never reached, because it stopped at the first
  failure] → run the whole of `check-marketplace.sh` with that version before committing.
- [`--scope` does not exist in 1.16.1] → the README names 2.4.2 as the minimum version.
- [The skills under `.claude/skills/` are links, which Git on Windows may check out as text
  files] → say it in the kit's README, with `openspec update` as the way to write them again;
  this has not been tried on Windows.
- [Raising the CLI later leaves the committed skills behind] → the kit's README says to run
  `openspec update` in the same change.
