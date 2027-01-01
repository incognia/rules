# AGENTS.md

Guidance for AI coding agents working in this marketplace repository. Replace every `<placeholder>`.

## What this repository is

The `<marketplace>` marketplace of Claude Code plugins for `<organisation>`. Members add it with `/plugin marketplace add <ssh-url>` and install plugins as `/plugin install <plugin>@<marketplace>`.

## Instance parameters

| Parameter | Value |
|-----------|-------|
| Project mode | `<corporate or personal>` |
| Format mode | `<multinational or regional>` |
| Local time zone (regional only) | `<POSIX TZ string, for example CST6>` |
| Changelog language | `<language>` |
| Licences | `<SPDX identifiers, default first>` |
| Config folder | `~/.config/<marketplace>/` |
| Environment prefix | `<PREFIX_>` |
| CI runners (checks / image build) | `<check-runner>` / `<build-runner>` |
| CI image registry | `<registry path>` |
| Origin | `<origin-url>` at tag `<vX.Y.Z>` |

## Plugin rules

- Layout: `plugins/<plugin>/` with `.claude-plugin/plugin.json`, `README.md`, `skills/<skill>/SKILL.md`, helpers in `scripts/`, references in `references/`. No top-level `bin/`.
- Skills are invoked as `/<plugin>:<skill>`; a skill name never repeats its plugin name.
- Every description (catalogue entry, plugin, skill) carries a summary in each description language; skills end each one with their usage.
- `${CLAUDE_PLUGIN_ROOT}` is substituted in `SKILL.md` but is not an environment variable in Bash: write the full path in every command, and name reference files by full path instead of relative links.
- A skill uses `context: fork` only when it needs no conversation history. A commit skill never does.
- Helper scripts: Python standard library only, `import python_check; python_check.require()` first, one JSON object on standard output, errors on standard error as `ERROR [field] reason`, exit codes documented in the header.
- Secrets never reach the repository, a command line, an output or the conversation: masked dialog, temporary file with mode `600`, standard input.
- The model talks and decides; scripts act and validate.

## Versions

- A plugin's `version` lives only in its `plugin.json` and changes in every release: users receive an update only when it changes.
- A catalogue entry never carries a `version`.
- See `RELEASING.md` for the checklist.

## Changes (OpenSpec)

This section is mandatory in `corporate` mode. A `personal` marketplace whose owner does not adopt the workflow deletes it, along with the line about OpenSpec in `CONTRIBUTING.md`.

Every change to a plugin, a script or the CI is an OpenSpec change, worked with the skills in `.agents/skills/` (`.claude/skills/` links to them), in this order:

1. `openspec-propose`: proposal, design, specs and tasks. It writes no code.
2. `openspec-apply-change`: before touching the code, and again when the change is taken up in another session. Reading `tasks.md` does not replace it.
3. `openspec-verify-change`: compare what was built with the specs. `openspec validate --strict` only checks the format.
4. `openspec-archive-change`: once the verification leaves nothing to correct, bring the main specs up to date and archive.

To correct a plan already written, use `openspec-update-change`. A change that only touches the README, its translations, `TODO.md` or `CHANGELOG.md` may go without one. When the OpenSpec CLI is raised, run `openspec update` in the same change so the skills match it.

## Validation (before every commit)

```bash
claude plugin validate .
```

```bash
claude plugin validate ./plugins/<plugin>
```

## CI

- No check downloads a tool when it runs: they are all in the CI image (`ci/Containerfile`), used by digest.
- To raise a tool or a base, change its version and checksum in `ci/` and merge; when the build job prints the new digest, raise it in the checks in a second change. If the build fails, the checks keep the digest they have.
- Raise the Python of `ci/bases.sh` before the minimums of `scripts/python_check.py`, or the checks fail.
- Never build the image on a personal computer: only the build job does.
- A check that can block a merge says above it the risk it prevents, what it depends on and what happens when that is down.

## Git workflow

1. Record the change with the changelog skill of the format mode.
2. Commit with the commit skill: atomic Conventional Commits in international English (UK), the plugin name as scope, `CHANGELOG.md` in the last commit of the series.
3. Open a reviewed merge or pull request; never push to the default branch.
