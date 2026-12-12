## MODIFIED Requirements

### Requirement: Per-session edit ledger
Where the agent tool runs plugin hooks, the plugin SHALL keep for each session a private ledger of the files it changes, through file tools or shell commands: whether each file already had uncommitted changes when the session first touched it, and the content the session left. It SHALL watch every worktree of a watched repository. The hooks SHALL never block or break a tool, and old ledgers SHALL be deleted.

#### Scenario: Edits through a shell command
- **WHEN** the session changes a file with a shell command instead of a file tool
- **THEN** the ledger records the file by what changed while the command ran

#### Scenario: Shell command naming another repository
- **WHEN** a shell command run from one repository changes files in another repository whose path it names
- **THEN** the ledger records those files as the session's own

#### Scenario: Worktree created by the session
- **WHEN** a shell command of the session creates a linked worktree and a later command changes files in it, even from outside it
- **THEN** the ledger records those files as the session's own

#### Scenario: Worktree created and written by one command
- **WHEN** a single shell command creates a linked worktree and changes files in it
- **THEN** the ledger records those files as the session's own

#### Scenario: Path kept in a variable
- **WHEN** a shell command assigns a path to a variable and changes files through that variable
- **THEN** the ledger records those files as the session's own; a value computed by a command substitution is not guessed

### Requirement: Foreign lines never reach a commit
Before every commit, `/git:commit` SHALL check the index against the session's edit ledger and SHALL NOT commit while a staged hunk is foreign: another session's ledger holds a file this session never changed, the hunk overlaps changes the file already had when the session first touched it, or it carries a change someone else made after the session. A file SHALL be accepted as staged only at the user's explicit request.

#### Scenario: Another session's lines in a staged file
- **WHEN** a staged file carries a hunk that another session wrote before or after this one
- **THEN** `/git:commit` reports the file and the hunk and commits nothing until only this session's hunks are staged or the other writer commits theirs

#### Scenario: Part of the session's own change
- **WHEN** the session stages only part of one contiguous change it wrote, leaving the rest for a later commit
- **THEN** the check accepts the staged part as the session's own

#### Scenario: A foreign file in the planned commit
- **WHEN** a file of the planned commit, or one the user named, carries lines this session did not write
- **THEN** the skill stops and asks the user, without changing the index or dropping the file from the commit on its own

#### Scenario: A foreign file outside the plan
- **WHEN** the index holds a file this session never changed and its plan never included
- **THEN** the skill unstages it, commits the planned files and reports the file it left out

#### Scenario: No ledger
- **WHEN** the agent tool does not run plugin hooks, or they were not loaded in the session
- **THEN** the skill says the check is unavailable and reviews `git diff --cached` file by file before committing

#### Scenario: File no ledger ever saw
- **WHEN** a staged file of the plan is held by no ledger, this session's or another's
- **THEN** the check reports it as untracked by any ledger, with its own label and exit code and its likely cause, and the skill commits nothing until the user confirms it is this session's work
