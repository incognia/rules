# Tasks

## 1. Ledger

- [x] 1.1 Watch every worktree of each repository a shell command may change
- [x] 1.2 Register a worktree, and its repository, as soon as a shell command creates it
- [x] 1.3 Resolve variables assigned in the same command, and the home directory, before looking up the command's paths; leave command substitutions alone
- [x] 1.4 Record a file written by the same shell command that creates its worktree

## 2. Check

- [x] 2.1 Report a staged file that no ledger ever saw as untracked by any ledger, with its own label and exit code, and a file that another session's ledger holds as foreign
- [x] 2.2 Name the likely cause of such a file (a linked worktree, a path in a variable or a script, or an edit before the hooks were loaded) and what to do
- [x] 2.3 Make the commit skill stop on such a file of the plan and ask the user before accepting it

## 3. Verification

- [x] 3.1 Tests that reproduce the three cases: a worktree edited from outside it, a path in a variable, and an edit made before the hooks were loaded
- [x] 3.2 Update the plugin README and version
- [x] 3.3 Once proven in an instance, fold these requirements into the `bootstrap-skill-marketplace` delta and the main `plugin-git` spec of the origin, and archive this change
