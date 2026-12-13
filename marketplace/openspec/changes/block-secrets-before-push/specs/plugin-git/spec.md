## ADDED Requirements

### Requirement: Secrets never reach a commit
Before the foreign lines check, `/git:commit`'s check SHALL scan the staged changes with gitleaks at `{GITLEAKS_VERSION}`, ignoring inline `gitleaks:allow` comments and applying only the exclusions of signed, unexpired exceptions. On a finding it SHALL exit with its own code and report each rule, file and line, never the value. The user's acceptance of a file SHALL NOT cover a secret, and the scan SHALL run even when there is no ledger.

#### Scenario: Secret staged
- **WHEN** a staged change carries a value gitleaks reports
- **THEN** the check exits with the secret code, names the rule, file and line without the value, and `/git:commit` commits nothing and asks the user to remove and rotate it or to request a signed exception

#### Scenario: Inline allow comment
- **WHEN** the line with the value carries a `gitleaks:allow` comment
- **THEN** the finding still blocks the commit

#### Scenario: Accepted file with a secret
- **WHEN** the user accepts a staged file as it is and that file carries a secret
- **THEN** the acceptance covers only the foreign lines check and the secret still blocks the commit

#### Scenario: No ledger
- **WHEN** the session has no ledger and a staged change carries a secret
- **THEN** the check reports the secret code rather than the missing ledger

### Requirement: Pinned scanner that fails closed
The scan SHALL use the gitleaks binary only when its version equals `{GITLEAKS_VERSION}`, otherwise `{GITLEAKS_IMAGE}` with the container engine chosen by `{ENV_PREFIX}CONTAINER_ENGINE` (Podman by default, Docker as the alternative). With neither, it SHALL fail closed with its own exit code and say how to install the pinned version.

#### Scenario: Binary at another version
- **WHEN** the installed gitleaks is not `{GITLEAKS_VERSION}` and a container engine is available
- **THEN** the scan runs from `{GITLEAKS_IMAGE}`

#### Scenario: No scanner
- **WHEN** neither a matching binary nor a container engine is available
- **THEN** the check exits with the unavailable-scanner code, commits nothing and prints how to install gitleaks `{GITLEAKS_VERSION}`

### Requirement: Agent pushes are scanned
Where the agent tool runs plugin hooks, a shell command of the session that pushes SHALL be blocked before it runs when the commits it would send, those no remote of the repository has, carry a secret or cannot be scanned. The block SHALL name the rule, file, line and commit, never the value, and SHALL not depend on the command's flags or on the Git hook.

#### Scenario: Secret in an earlier commit
- **WHEN** the session pushes a branch whose unpublished commits include one with a secret
- **THEN** the command does not run, and the session is told the commit, rule, file and line

#### Scenario: Push that skips Git hooks
- **WHEN** the session's push command carries `--no-verify`
- **THEN** the scan still runs and blocks a secret

#### Scenario: Nothing new to send
- **WHEN** every commit of the push is already on a remote
- **THEN** the command runs without a scan

### Requirement: Pre-push hook for commits made by hand
`/git:init` SHALL install a `pre-push` hook in the repository's hooks folder, honouring `core.hooksPath`, that runs the same scan on the commits being pushed with the installed plugin version. It SHALL be marked as the plugin's, and a hook the plugin did not write SHALL never be replaced. The skill SHALL report whether the hook is installed and gitleaks is available.

#### Scenario: Push by hand with a secret
- **WHEN** a person pushes commits made by hand and one carries a secret
- **THEN** the hook rejects the push and names the commit, rule, file and line, never the value

#### Scenario: Existing hook of another tool
- **WHEN** the repository already has a `pre-push` hook the plugin did not write
- **THEN** `/git:init` leaves it unchanged and explains how to call the plugin's scan from it

#### Scenario: Plugin updated
- **WHEN** the plugin is updated after the hook was installed
- **THEN** the hook runs the new version without being installed again

### Requirement: Exclusions only from signed exceptions
A false positive SHALL be excluded only through the repository's gitleaks ignore file generated from `{SECRET_EXCEPTIONS}`, never edited by hand. Each exception SHALL carry its expiry in a fixed marker, never in free text, and SHALL stop applying after the end of that day in `{EXCEPTIONS_TZ}`; the scan SHALL report it. A short fingerprint (file, rule, line) SHALL match staged changes and the history; a long one (commit, file, rule, line) SHALL match only that commit.

#### Scenario: Signed exception
- **WHEN** a staged finding matches an unexpired exclusion of the generated ignore file
- **THEN** the scan does not report it

#### Scenario: Expired exception
- **WHEN** the matching exclusion's expiry day has ended in `{EXCEPTIONS_TZ}`
- **THEN** the finding blocks the commit and the scan names the expired exception

#### Scenario: Long fingerprint on a staged finding
- **WHEN** the only exclusion for a staged finding carries a commit in its fingerprint
- **THEN** it does not apply, because the staged change has no commit yet, and the finding blocks

#### Scenario: Expiry without its marker
- **WHEN** an exception of the ignore file has no expiry marker, or gives the date only in free text
- **THEN** it does not apply and the scan names it

#### Scenario: Instance without a source of exceptions
- **WHEN** the instance defines no `{SECRET_EXCEPTIONS}`
- **THEN** no exclusion applies and every finding blocks

## MODIFIED Requirements

### Requirement: Per-session edit ledger
Where the agent tool runs plugin hooks, the plugin SHALL keep for each session a private ledger of the files it changes, through file tools or shell commands: whether each file already had uncommitted changes when the session first touched it, and the content the session left. It SHALL watch every worktree of a watched repository. Keeping the ledger SHALL never block or break a tool; only the secret scan of a push may block one. Old ledgers SHALL be deleted.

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
