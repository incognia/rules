# Tasks

## 1. OpenSpec version

- [x] 1.1 Raise `@fission-ai/openspec` to 2.4.2 in `package.json` and `package-lock.json`, taking both from the Dependabot branch; `node_modules/.bin/openspec --version` prints 2.4.2
- [x] 1.2 Add the blank line after `## Purpose` to the eight main specs with an edit, never by overwriting them; `scripts/check-marketplace.sh` passes the step "Main specs equal the archived change"

## 2. Repository

- [x] 2.1 Fold the requirement "Changes are worked through OpenSpec" into the main `marketplace-repository` spec and the bootstrap delta, with the same text; `scripts/check-marketplace.sh` passes
- [x] 2.2 Add to the kit's `AGENTS.md` a section with the order of the skills and what may go without a change, and a pointer to it in the kit's `CONTRIBUTING.md`; every statement matches the requirement
- [x] 2.3 In `marketplace/README.md` and `marketplace/kit/README.md`, install the skills in the repository with the commands of design.md, the minimum version, the effect on the personal settings, Windows and `openspec update`; the commands run in an empty repository with an isolated home folder and leave the verification skill in it
- [x] 2.4 Update the bootstrap `tasks.md` (2.1 and 2.4) and the migration plan of its `design.md` so they agree with the README; `openspec validate bootstrap-skill-marketplace --strict` passes

## 3. Plugin `git`

- [x] 3.1 Fold the two requirements about the request description into the main `plugin-git` spec and the bootstrap delta, with the same text; `scripts/check-marketplace.sh` passes
- [x] 3.2 Add the table of section titles to the bootstrap `design.md` and name the five sections in its task 4.10; the titles are equal in both

## 4. Integration

- [x] 4.1 Run the whole of `scripts/check-marketplace.sh` and the Markdown lint with the versions of `package.json`; both pass
- [x] 4.2 Search the changed files for names, addresses or registries of any organisation; there are none

## Workflow follow-up

- Verify the change with the verification skill, then archive it without letting the archive rewrite the main specs, which already carry the requirements.
- After the push, check the CI of `main` and that the Dependabot request for OpenSpec closed.
