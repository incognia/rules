# Tasks

## 1. Parameters

- [x] 1.1 Add `{ORIGIN_URL}` to the table of the bootstrap `design.md` and to its task 1.2, and use it in the bootstrap `design.md`, `proposal.md` and `tasks.md` and in the kit's `AGENTS.md`; outside that table, `marketplace/README.md`, the archive and the licence, no file of `marketplace/` spells the address
- [x] 1.2 Correct the table of D12 and the row of `{REGION_LANGUAGE}` so they say what the `plugin-git` spec says; reading both side by side shows no difference

## 2. Repository

- [x] 2.1 Fold the two modified requirements and the added one into the main `marketplace-repository` spec and the bootstrap delta, with the same text; `scripts/check-marketplace.sh` passes
- [x] 2.2 Say in the kit's `AGENTS.md` and `CONTRIBUTING.md`, and in tasks 2.1 and 2.4 of the bootstrap, that the OpenSpec workflow belongs to `corporate` mode and what a `personal` instance does; the wording agrees with the requirement
- [x] 2.3 In `marketplace/README.md`, give the commands of each mode, the origin address once, Node.js 22.20 or later and the notice with the link to `APRENDIZAJES.md`; correct `marketplace/kit/README.md` to match; the commands of both modes run in an empty repository with an isolated home folder, and the personal one leaves no skill and no changed setting

## 3. CI

- [x] 3.1 Pin `actions/checkout` by commit in `github.yaml` and `github-image.yaml`, with its version in a comment; the hash equals the one the action's repository gives for that version
- [x] 3.2 Make `scripts/check-kit-ci.sh` reject an action by tag or branch, also in `github-image.yaml`, and add tests: a hash, a local action and a container action by digest pass; a tag, a branch and a short hash fail

## 4. Integration

- [x] 4.1 Run `scripts/check-marketplace.sh`, shellcheck and the Markdown lint; all pass
- [x] 4.2 Search the changed files for names, addresses or registries of any organisation; there are none

## Workflow follow-up

- Verify the change with the verification skill, then archive it without letting the archive rewrite the main specs.
- After the push, check the CI of `main`; then propose publishing `v0.3.0` with `/release`.
