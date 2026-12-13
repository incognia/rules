## ADDED Requirements

### Requirement: Secrets are reported before a commit
Before the foreign lines check, `/git:commit`'s check SHALL scan the staged changes with gitleaks at `{GITLEAKS_VERSION}`, ignoring inline `gitleaks:allow` comments and applying only the exclusions of signed, unexpired exceptions. On a finding it SHALL warn with each rule, file and line, never the value, and the commit SHALL go on; in a repository with strict mode on it SHALL instead exit with its own code and commit nothing. The scan SHALL run even when there is no ledger.

#### Scenario: Secret staged
- **WHEN** a staged change carries a value gitleaks reports and strict mode is off
- **THEN** the check warns with the rule, file and line without the value, the commit goes on, and `/git:commit` tells the user to remove and rotate the value or to request a signed exception

#### Scenario: Secret staged in strict mode
- **WHEN** the repository has strict mode on and a staged change carries a secret
- **THEN** the check exits with the secret code and `/git:commit` commits nothing

#### Scenario: Inline allow comment
- **WHEN** the line with the value carries a `gitleaks:allow` comment
- **THEN** the finding is still reported

#### Scenario: Accepted file with a secret
- **WHEN** strict mode is on, the user accepts a staged file as it is and that file carries a secret
- **THEN** the acceptance covers only the foreign lines check and the secret still blocks the commit

#### Scenario: No ledger
- **WHEN** the session has no ledger and a staged change carries a secret
- **THEN** the secret is reported all the same

### Requirement: Pinned scanner that is never a prerequisite
The scan SHALL use the gitleaks binary only when its version equals `{GITLEAKS_VERSION}`, otherwise `{GITLEAKS_IMAGE}` with the container engine chosen by `{ENV_PREFIX}CONTAINER_ENGINE` (Podman by default, Docker as the alternative) and, if that one fails, with the other. With no working scanner it SHALL warn that nothing was scanned and say how to install the pinned version, and the commit or push SHALL go on.

#### Scenario: Binary at another version
- **WHEN** the installed gitleaks is not `{GITLEAKS_VERSION}` and a container engine works
- **THEN** the scan runs from `{GITLEAKS_IMAGE}`

#### Scenario: Chosen engine fails
- **WHEN** the engine chosen by `{ENV_PREFIX}CONTAINER_ENGINE` does not work and the other one does
- **THEN** the scan runs with the other engine

#### Scenario: No scanner
- **WHEN** neither a matching binary nor a working container engine is available
- **THEN** the check warns that nothing was scanned, prints how to install gitleaks `{GITLEAKS_VERSION}`, and the commit or push goes on, in strict mode too

### Requirement: Agent pushes with a secret are blocked
Where the agent tool runs plugin hooks, a shell command of the session that pushes SHALL be blocked before it runs when the commits it would send, those no remote of the repository has, carry a secret. This SHALL be the only block by default. It SHALL name the rule, file, line and commit, never the value, and SHALL not depend on the command's flags or on the Git hook.

#### Scenario: Secret in an earlier commit
- **WHEN** the session pushes a branch whose unpublished commits include one with a secret
- **THEN** the command does not run, and the session is told the commit, rule, file and line

#### Scenario: Push that skips Git hooks
- **WHEN** the session's push command carries `--no-verify`
- **THEN** the scan still runs and blocks a secret

#### Scenario: Nothing new to send
- **WHEN** every commit of the push is already on a remote
- **THEN** the command runs without a scan

#### Scenario: Push that cannot be scanned
- **WHEN** no scanner works when the session pushes
- **THEN** the session is warned that nothing was scanned and the command runs

### Requirement: Optional pre-push hook for commits made by hand
`/git:init` SHALL ask whether to install a `pre-push` hook in the repository's hooks folder, honouring `core.hooksPath`, and whether to turn strict mode on for that repository. The hook SHALL run the same scan on the commits being pushed with the installed plugin version, warn on a finding and let the push go on, or reject it in strict mode. It SHALL be marked as the plugin's and SHALL never replace a hook the plugin did not write.

#### Scenario: Push by hand with a secret
- **WHEN** a person pushes commits made by hand, one carries a secret and strict mode is off
- **THEN** the hook warns with the commit, rule, file and line, never the value, and the push goes on

#### Scenario: Push by hand in strict mode
- **WHEN** the repository has strict mode on and a pushed commit carries a secret
- **THEN** the hook rejects the push

#### Scenario: Hook declined
- **WHEN** the user answers that they do not want the hook
- **THEN** `/git:init` installs nothing and reports that pushes made by hand are not scanned

#### Scenario: Existing hook of another tool
- **WHEN** the repository already has a `pre-push` hook the plugin did not write
- **THEN** `/git:init` leaves it unchanged and explains how to call the plugin's scan from it

#### Scenario: Plugin updated
- **WHEN** the plugin is updated after the hook was installed
- **THEN** the hook runs the new version without being installed again

### Requirement: Scan switched off by the environment
When `{ENV_PREFIX}SECRET_SCAN` is `off` in the environment, the commit check and the `pre-push` hook SHALL skip the scan and say so. The hook that guards an agent's pushes SHALL read the variable only from the environment of its own process, never from the text of the command it inspects.

#### Scenario: Variable set by the user
- **WHEN** the user starts their shell or session with `{ENV_PREFIX}SECRET_SCAN=off`
- **THEN** no scan runs, and the check says the scan is off

#### Scenario: Variable written in an agent's command
- **WHEN** an agent session writes `{ENV_PREFIX}SECRET_SCAN=off` in front of its own push command
- **THEN** the scan still runs and blocks a secret

### Requirement: Exclusions only from signed exceptions
A false positive SHALL be excluded only through the repository's gitleaks ignore file generated from `{SECRET_EXCEPTIONS}`, never edited by hand. Each exception SHALL carry its expiry in a fixed marker, never in free text, and SHALL stop applying after the end of that day in `{EXCEPTIONS_TZ}`; the scan SHALL report it. A short fingerprint (file, rule, line) SHALL match staged changes and the history; a long one (commit, file, rule, line) SHALL match only that commit.

#### Scenario: Signed exception
- **WHEN** a staged finding matches an unexpired exclusion of the generated ignore file
- **THEN** the scan does not report it

#### Scenario: Expired exception
- **WHEN** the matching exclusion's expiry day has ended in `{EXCEPTIONS_TZ}`
- **THEN** the finding is reported and the scan names the expired exception

#### Scenario: Long fingerprint on a staged finding
- **WHEN** the only exclusion for a staged finding carries a commit in its fingerprint
- **THEN** it does not apply, because the staged change has no commit yet, and the finding is reported

#### Scenario: Expiry without its marker
- **WHEN** an exception of the ignore file has no expiry marker, or gives the date only in free text
- **THEN** it does not apply and the scan names it

#### Scenario: Instance without a source of exceptions
- **WHEN** the instance defines no `{SECRET_EXCEPTIONS}`
- **THEN** no exclusion applies and every finding is reported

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
