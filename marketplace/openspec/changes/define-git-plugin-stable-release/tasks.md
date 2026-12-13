# Tasks

## 1. Interface

- [ ] 1.1 Document every script entry point the skills call (subcommands, flags, output and exit codes) in its help text and in the plugin README, with one table of exit codes per script
- [ ] 1.2 Record in the README which parts are the stable interface and which are internal

## 2. Tests

- [ ] 2.1 Cover every documented exit code of every script with a unit test
- [ ] 2.2 Cover every ledger case: file tools, a shell command, another repository named in a command, a worktree created in the same command or an earlier one, a path in a variable, a file another session holds, a file no ledger saw, no ledger at all
- [ ] 2.3 Run the tests in the marketplace's CI

## 3. Try-outs

- [ ] 3.1 Run every skill end to end on every kind of machine the instance supports, and record the result
- [ ] 3.2 Run the daily flow (init, changelog, commit, request, release) with one user of every team of a `corporate` instance, or with the owner of a `personal` one
- [ ] 3.3 Run `/git:init`, `/git:mr` and `/git:release` on a real repository of each forge
- [ ] 3.4 Run the commit gate with two orchestrators on different machines, including a session that reaches none of them

## 4. Documentation and release

- [ ] 4.1 Check in CI that the README translations have the same sections, tables, versions and code blocks as `README.md`
- [ ] 4.2 Write the deprecation policy in the plugin README
- [ ] 4.3 Keep a release checklist with the evidence of every criterion, and release 1.0.0 only when it is complete
- [ ] 4.4 Once an instance has released 1.0.0, fold these requirements into the `bootstrap-skill-marketplace` delta and the main `plugin-git` spec of the origin, and archive this change
