## ADDED Requirements

### Requirement: Stable release gate
The `git` plugin SHALL be released as 1.0.0 only when every stable release criterion of this capability holds, each with evidence recorded in a release checklist of the instance (a test, a CI job or a try-out with its date and result). Before 1.0.0 a minor release MAY change the interface; from 1.0.0 on the deprecation policy applies.

#### Scenario: A criterion without evidence
- **WHEN** the release checklist lacks the evidence of one criterion
- **THEN** the plugin is not released as 1.0.0, and the checklist names the missing criterion

#### Scenario: README translations not checked in CI
- **WHEN** no CI job checks that the plugin README's translations match `README.md`, as the cross-cutting rules require
- **THEN** the plugin is not released as 1.0.0

### Requirement: Documented script interface
Every script entry point that a skill calls SHALL document its subcommands, flags, output and exit codes in its own help text and in the plugin README, and the README SHALL say which of them form the stable interface. Each exit code SHALL have one meaning per script.

#### Scenario: A caller reads an exit code
- **WHEN** another skill, plugin or orchestrator acts on a script's exit code
- **THEN** the code and its meaning are in the script's help text and in the README, and the same code never means two things in that script

### Requirement: Tests for every exit code and ledger case
Every documented exit code of every script SHALL have a unit test, and so SHALL every case of the per-session edit ledger and its check. The tests SHALL run in the marketplace's CI.

#### Scenario: New exit code
- **WHEN** a script gains an exit code
- **THEN** the same change adds its test and documents it, or CI fails

#### Scenario: Ledger cases
- **WHEN** the tests of the ledger and its check run
- **THEN** they cover file tools, a shell command, another repository named in a command, a worktree created in the same command or an earlier one, a path in a variable, a file another session holds, a file no ledger saw and no ledger at all

### Requirement: Try-outs before 1.0.0
Before 1.0.0, every skill SHALL have run end to end on every kind of machine the instance supports; the daily flow SHALL have run with one user of every team in `{TEAMS}` of a `corporate` instance; `/git:init`, `/git:mr` and `/git:release` SHALL have run on a real repository of each forge; and the commit gate SHALL have run with two orchestrators on different machines.

#### Scenario: Orchestrator not reachable
- **WHEN** during the try-out a session reaches none of the orchestrators its repository declares
- **THEN** it stops and asks for its request to be relayed, and the try-out records it

#### Scenario: A forge not tried
- **WHEN** one forge has no recorded try-out of the request and release skills
- **THEN** the plugin is not released as 1.0.0

#### Scenario: Personal instance
- **WHEN** the instance is `personal` and has no teams
- **THEN** the daily flow is tried by its one owner, and the other try-outs apply unchanged

### Requirement: Deprecation policy
From 1.0.0 on, removing or renaming a skill, a script flag or subcommand, an exit code or a profile field SHALL happen only in a major release. A deprecated element SHALL keep working for at least one minor release, warn once per session naming its replacement, and be listed in the changelog; a profile written by an older version SHALL still be read, and migrated without losing values.

#### Scenario: Renamed flag
- **WHEN** a minor release renames a script flag
- **THEN** the old flag still works, warns with the new name, and is removed only in the next major release

#### Scenario: Old profile
- **WHEN** a release adds a profile field
- **THEN** a profile without it still passes with a warning, and the form asks for the field once
