---
name: release
description: "Publish a semantic release non-interactively on GitHub or GitLab, checking earlier tags and releases and writing the notes from the CHANGELOG and the real commits. Usage: /release vX.Y.Z"
---

# Publishing a release

## When to use

When a new version of the repository is going to be published, for example `/release v0.5.0`.

## Required argument

- Target version in the strict format `vX.Y.Z` (SemVer with the `v` prefix).

## Instructions

1. **Read the full CoT**: load `~/rules/cot/release.md` from line 1 to the end.
2. **Validate the argument**: confirm that it matches `^v[0-9]+\.[0-9]+\.[0-9]+$`.
3. **Detect the repository's context**:
   - platform from the URL of `origin`: `github.com` → `gh`; GitLab (`gitlab.com` or a self-hosted instance) → `glab`;
   - project (`owner/repo`) derived from the URL of `origin`, never from `gh repo view`: in a fork, `gh` resolves to the upstream repository by default;
   - branch flow: if `dev` exists (locally or on `origin`), `dev → main`; otherwise publish straight from `main`;
   - language of the notes: the repository's primary language, with the same detection as `/changelogger` (Spanish Mexican or international English, UK).
4. **Validate the state and the baseline**:
   - clean working tree and release branch in sync with `origin` (nothing to push or pull);
   - every existing `v*` tag in the `vX.Y.Z` format, with no duplicates without the prefix;
   - the target version exists neither as a tag (local or remote) nor as a release;
   - if the repository declares its own baseline of tags and releases in its `AGENTS.md`, validate it too.
5. **Validate the chosen version**: compare it with the changes since the previous tag (`BREAKING` → MAJOR, or MINOR while at `0.x`; `feat` → MINOR; only `fix`/`docs`/`chore` → PATCH). If it does not fit, warn and ask for confirmation before going on.
6. **Derive the name and the notes**:
   - range from the previous tag (or from the first commit if there is none); in a fork, say whether the previous tag comes from the upstream repository;
   - main source: the `CHANGELOG.md` entries after the previous tag, keeping credits (PRs, authors, forks); complement: the commits of the range;
   - final name: `vX.Y.Z — Descriptor`, with a short descriptor in the language of the notes;
   - notes: short introduction + features section (`## Funcionalidades incluidas` or `## What's included`) + bullets; add `## Cambios incompatibles` / `## Breaking changes` if there are any.
7. **Publish**:
   - with `dev`: fast-forward `main` from `dev` and push `main`;
   - create the annotated tag on `main` and push it;
   - create or update the release with `--notes-file` (`gh release create … --repo owner/repo --verify-tag` or `glab release create …`); on GitHub, always pass `--repo` explicitly.
8. **Verify the publication**: one remote tag, the release exists, name and notes follow the convention.
9. **Close the flow**: go back to `dev` if it exists; otherwise stay on `main`.

## Critical rules

- Never publish a tag without the `v` prefix.
- No interactive editors for releases or tags; use non-interactive commands and a notes file.
- If there is an inconsistency (a duplicated or badly formatted tag or release), fix it first and publish afterwards.
- The notes are in the repository's primary language; never mix languages with the CHANGELOG.
- On GitHub, every `gh` command carries `--repo` with the project derived from `origin`; without it, in a fork the release would land in somebody else's repository.
- Do not invent changes: every bullet must be traceable to a CHANGELOG entry or a commit of the range.
- Publishing tags and releases is a public action: the `/release vX.Y.Z` invocation is the authorisation; on any warning (doubtful version, inconsistent baseline, branch out of sync), stop and ask.
- The conversation with the user stays in Spanish Mexican.

## References

- Detailed CoT: `~/rules/cot/release.md`
- Canonical rules: `~/rules/rulesets/RELEASING.md`
- Commit and changelog flow: `~/rules/rulesets/COMMITTING.md`, `~/rules/cot/changelog.md` (language detection)
