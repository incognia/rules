# plugin-git Specification

## Purpose

Defines the `git` plugin: a per-user identity profile and repository set-up, changelog maintenance in a UTC variant and a local-time variant, atomic commits behind a changelog gate, merge or pull requests and semantic releases on GitLab and GitHub, and the organisation's licence.

## Requirements

### Requirement: Per-user Git profile
The plugin SHALL keep one profile per user in `{CONFIG_DIR}/git-profile.json` (or the path in `{ENV_PREFIX}GIT_PROFILE`), mode `600`, holding full name, email, conversation language and, per forge host (`{GIT_HOST_DOMAIN}` first), the forge user and the SSH key name and folder; it SHALL be read and written only through the plugin's profile script.

#### Scenario: No profile yet
- **WHEN** a user runs `/git:init` for the first time on a machine
- **THEN** the profile check reports that there is no profile and the skill shows the form

#### Scenario: Valid profile
- **WHEN** the profile exists and passes validation
- **THEN** `/git:init` shows it in one line and goes on to configure the repository without asking again

### Requirement: Corporate profiles carry company data
In a `corporate` instance, the profile SHALL also hold the user's `{COMPANY_FIELDS}` (team, role, job title and email signature), asked once in the `/git:init` form; the company's name and legal name SHALL come from `{ORG}` and `{LICENCE_HOLDER}`, never typed by the user. A `personal` profile SHALL NOT ask for them.

#### Scenario: First run in a corporate instance
- **WHEN** a user of a corporate instance fills the form for the first time
- **THEN** the form asks for their team, role, job title and email signature, and shows the company name without asking for it

#### Scenario: First run in a personal instance
- **WHEN** the owner of a personal instance fills the form
- **THEN** it asks only for name, forge user, email, SSH key and language

#### Scenario: Corporate profile missing company data
- **WHEN** an existing corporate profile lacks the job title
- **THEN** the profile check reports `ERROR [job_title]` and the form asks only for it

### Requirement: Only allowed email domains
In a `corporate` instance, the profile and every commit SHALL use an email in `{EMAIL_DOMAINS}`, with the first domain suggested as preferred; personal or other domains SHALL be rejected when saving the profile and when committing. A `personal` instance SHALL accept any email the user owns.

#### Scenario: Personal email in the form
- **WHEN** a user of a corporate instance types an email outside `{EMAIL_DOMAINS}`
- **THEN** saving fails with `ERROR [email]` and the form asks only for the email again

#### Scenario: Personal instance
- **WHEN** the owner of a personal instance types their personal email
- **THEN** the profile is saved

### Requirement: The SSH key authenticates as the declared forge user
Before saving, the profile script SHALL check, on each forge host the profile records and with `ssh -T git@<host>`, that its key, offered alone (identities-only, ignoring the SSH configuration and agent), authenticates as the declared forge user; the form SHALL offer only keys that do.

#### Scenario: Key registered to another account
- **WHEN** the chosen key authenticates as a different forge user
- **THEN** the profile is not saved and the user is told which account the key belongs to

#### Scenario: Several local keys
- **WHEN** the user has several keys and some are not registered on the forge
- **THEN** each key is checked on its own and an unregistered key is never mistaken for another

#### Scenario: Self-hosted forge on another port or SSH user
- **WHEN** the target remote is `ssh://git@forge.example.com:2222/group/repo.git`
- **THEN** the key check connects with the SSH user, host and port of that URL, and `core.sshCommand` keeps working without an entry in the user's SSH configuration

### Requirement: Creating and registering a key
When the user has no suitable key, `/git:init` SHALL offer to create an ed25519 key with a name they choose and their profile email as its comment, refusing existing names and disallowed emails, print only its public key, open the forge's SSH-keys page and re-check up to three times.

#### Scenario: New key added on the forge
- **WHEN** the user creates a key, adds the public key on the forge and confirms
- **THEN** the skill checks that it authenticates as the chosen user and saves the profile

#### Scenario: Key not added correctly
- **WHEN** the key still does not authenticate after the user confirms three times
- **THEN** the skill stops and explains the likely causes

#### Scenario: Generated key type
- **WHEN** `/git:init` generates a key for a user whose other keys are RSA
- **THEN** the new key is ed25519

### Requirement: Profile form
The first-run form SHALL offer detected candidates (full names, forge users per local key, allowed emails and suggestions built from the name) and always a free-text option; when the profile is invalid, it SHALL ask only the fields that failed.

#### Scenario: Profile missing only the language
- **WHEN** an older profile lacks `language`
- **THEN** the form asks only for the language, defaulting to the detected one

### Requirement: Per-repository configuration
`/git:init [ssh_url] [branch]` SHALL set `user.name`, `user.email` and `core.sshCommand` (the profile key for the remote's host, with identities-only) in the repository's own configuration, the branch (default `main`) and an SSH-only `origin`, then test access with `git ls-remote origin HEAD`.

#### Scenario: HTTPS remote given
- **WHEN** the user gives an HTTPS remote URL
- **THEN** the skill proposes its SSH form and uses it only after the user confirms

#### Scenario: No access to the project
- **WHEN** `git ls-remote origin HEAD` fails
- **THEN** the skill reports a wrong key or missing access instead of continuing

### Requirement: A valid key for every target repository
`/git:init` SHALL configure a key that authenticates on the target remote's host and can read the repository. When the profile has no key for that host, the skill SHALL offer the user's local keys that authenticate there, and otherwise generate an ed25519 key, guide its registration on that forge and record it in the profile for that host.

#### Scenario: Repository on another forge
- **WHEN** the profile only has a key for `{GIT_HOST_DOMAIN}` and the target remote is on another forge
- **THEN** the skill finds or generates a key that authenticates on that forge, records it for that host and configures the repository with it

#### Scenario: Account without access to the repository
- **WHEN** the key authenticates on the host but `git ls-remote` is refused
- **THEN** the skill reports that the account lacks access to that repository and does not generate another key for it

#### Scenario: Repositories on two forges
- **WHEN** the user sets up one repository on GitLab and another on GitHub
- **THEN** each repository's `core.sshCommand` names the key of its own host

### Requirement: Canonical changelog format
`CHANGELOG.md` SHALL start with its title, a note naming the time zone of its dates and a markdownlint-disable comment, then one `## [YYYY-MM-DD] - Title` block per day, newest first, each with `- type: description` bullets; it SHALL NOT have `###` headings or an unreleased block.

#### Scenario: Two changes on the same day
- **WHEN** two runs on the same day add bullets
- **THEN** both bullets sit under one heading for that date

### Requirement: UTC changelog variant
`/git:changelog` SHALL write dates in UTC and bullets in international English (UK), so teams in different time zones share the same calendar day; it is the default changelog skill when `{FORMAT_MODE}` is `multinational`.

#### Scenario: Late evening in a western time zone
- **WHEN** a change is recorded at 23:30 local time in a zone six hours behind UTC
- **THEN** the entry is dated the next calendar day, as in UTC

### Requirement: Local-time changelog variant
`/git:changelogger` SHALL write dates in `{LOCAL_TZ}` and bullets in the repository's primary language: that of existing entries, otherwise the majority language of its README and documents, otherwise `{REGION_LANGUAGE}`. It is the default when `{FORMAT_MODE}` is `regional`, SHALL never label a UTC date as local and SHALL follow the plugin's language reference.

#### Scenario: Spanish repository without a changelog
- **WHEN** a repository whose documents are mostly Spanish gets its first changelog through `/git:changelogger`
- **THEN** the file uses a Spanish title, a `{LOCAL_TZ}` note and Spanish bullets

### Requirement: New changelogs follow the format gate
In create mode, a changelog skill SHALL use the variant of the `{FORMAT_MODE}` shipped with the plugin; an existing changelog SHALL keep the convention its header note declares, whatever the mode. With no declared mode and no changelog, the skill SHALL stop and ask instead of guessing.

#### Scenario: Regional instance, repository with a UTC changelog
- **WHEN** a regional instance works on a repository whose changelog declares UTC dates
- **THEN** the entry is added in UTC and international English (UK), and the formats never mix in one file

#### Scenario: Wrong skill for a new repository
- **WHEN** a user of a `regional` instance runs `/git:changelog` on a repository with no changelog
- **THEN** the skill says the instance's mode is `regional`, suggests `/git:changelogger` and creates the file only if the user confirms UTC for that repository

#### Scenario: Plugin without a declared mode
- **WHEN** the plugin's data file has no mode and the repository has no changelog
- **THEN** the skill asks whether the repository is regional or multinational before creating anything

### Requirement: Local dates use a POSIX time-zone string
Every command that computes a local date SHALL set `TZ` to `{LOCAL_TZ}`, a full POSIX time-zone string that needs no time-zone database: a fixed offset for a zone without daylight saving (`CST6`) or the offset with its daylight-saving rules (`IST-2IDT,M3.4.4/26,M10.5.0`). It SHALL never use an IANA name or the system's default zone.

#### Scenario: Git Bash without a time-zone database
- **WHEN** `/git:changelogger` runs at 18:30 Mexico City time in Git Bash on Windows, which has no time-zone database
- **THEN** the entry is dated that same day, not the next one

#### Scenario: Region with daylight saving
- **WHEN** a regional instance's zone observes daylight saving, such as Israel
- **THEN** `{LOCAL_TZ}` carries its rules (`IST-2IDT,M3.4.4/26,M10.5.0`) and a change recorded at 23:30 local time is dated that same day in both summer and winter

#### Scenario: IANA name in the parameters
- **WHEN** an instance sets `{LOCAL_TZ}` to an IANA name such as `America/Mexico_City`
- **THEN** the bootstrap rejects it and asks for the equivalent POSIX string (`CST6`)

### Requirement: Deterministic changelog modes
Both changelog skills SHALL pick a mode from the file's state: create when missing; normalise an untracked non-canonical file; insert into a canonical file; and stop on a tracked non-canonical file, reporting the deviations and suggesting the other variant when that is the cause.

#### Scenario: Tracked changelog in the other convention
- **WHEN** `/git:changelog` runs on a tracked changelog dated in local time
- **THEN** it changes nothing, reports the deviations and suggests `/git:changelogger`

### Requirement: Insert-only, idempotent changelog edits
A changelog skill SHALL only add lines inside today's block, with one exception: the title of today's heading, replaced in place on the user's explicit order. It SHALL never edit or reorder older blocks without an explicit instruction, and SHALL produce no diff when run again with no new changes.

#### Scenario: Re-run without new changes
- **WHEN** a changelog skill runs twice on the same repository state
- **THEN** the second run leaves `CHANGELOG.md` unchanged

#### Scenario: Edit touches an older block
- **WHEN** the diff after an edit shows a removed line or a change outside today's block
- **THEN** the skill discards the attempt and stops after three failed attempts

### Requirement: Bullets cover every group of their commit
Before writing, a changelog skill SHALL read the full diff of every changed file and group its hunks by purpose, and each bullet SHALL describe every group of the commit that carries it. When one file mixes groups, the skill SHALL NOT stop or ask: it writes one bullet per group, each for its own atomic commit, and reports which hunks of the file go with each bullet, unless the arguments ask for another grouping.

#### Scenario: Shared block plus fixes of its own
- **WHEN** a file's diff carries a block synchronised from another repository plus fixes of its own
- **THEN** the skill writes one bullet per group, each for its own commit, and reports which hunks of the file go with each bullet, without stopping to ask

#### Scenario: Grouping given in advance
- **WHEN** the caller's arguments ask for another grouping, for example a single commit
- **THEN** the skill follows them

### Requirement: Changelog bullets follow the commit plan
When one run adds several bullets, they SHALL be ordered by the atomic commits that will carry them: the bullet of the last commit (the one that carries `CHANGELOG.md`) on top. The changelog skills SHALL NOT commit.

#### Scenario: Three atomic commits
- **WHEN** a change will be committed as a fix, a feature and a documentation commit, in that order
- **THEN** today's block shows the documentation bullet first, then the feature, then the fix

### Requirement: Today's title follows the day's changes
After adding bullets, a changelog skill SHALL check that today's heading still names the day's changes and, when it only describes the first ones, report it and propose a title for the whole block. It SHALL change the title only on the user's explicit order, and then only today's title: never the date, never another block's heading.

#### Scenario: Title of the first change only
- **WHEN** today's block, titled after its first commit, receives bullets on other subjects
- **THEN** the skill keeps the title, says it no longer covers the block and proposes one

#### Scenario: Explicit retitle
- **WHEN** the user runs the skill with `retitle: <title>`
- **THEN** only the title of today's heading changes, and the diff shows that one replaced line plus any added bullets

### Requirement: The repository's Git policy is not asked again
`/git:changelog`, `/git:changelogger` and `/git:commit` SHALL read the Git or commit section of the repository's `AGENTS.md` (or `CLAUDE.md`) and SHALL NOT warn, recommend another flow or ask for confirmation about what it settles: direct pushes to the default branch, a branch and request per change, who authorises a chain of commits.

#### Scenario: Direct pushes authorised
- **WHEN** `AGENTS.md` says one order from the owner authorises the whole chain and commits go straight to the default branch
- **THEN** neither changelog skill nor `/git:commit` asks for a branch, a request or a confirmation

#### Scenario: Change against a stated rule
- **WHEN** a change contradicts a rule that `AGENTS.md` states
- **THEN** the skill quotes that rule instead of giving its own advice

### Requirement: Identity check before committing
Once per session and repository, `/git:commit` SHALL check that the repository's `user.name` and `user.email` match the profile, the email is in `{EMAIL_DOMAINS}` (corporate instances), `core.sshCommand` uses the profile key and `origin` is SSH; any mismatch stops it and suggests `/git:init`.

#### Scenario: Email outside the allowed domains
- **WHEN** a repository of a `corporate` instance is configured with an email outside `{EMAIL_DOMAINS}`
- **THEN** `/git:commit` stops before staging anything

#### Scenario: Email that differs from the profile
- **WHEN** a repository of a `personal` instance is configured with an email other than the profile's
- **THEN** `/git:commit` stops before staging anything and suggests `/git:init`

### Requirement: Changelog gate
`/git:commit` SHALL abort when `CHANGELOG.md` has no staged, unstaged or untracked change and suggest a changelog skill; the gate checks that the changelog changed, not its language or time zone.

#### Scenario: Commit without a changelog entry
- **WHEN** a user runs `/git:commit` and `CHANGELOG.md` is unchanged
- **THEN** nothing is committed and the user is told to run `/git:changelog` or `/git:changelogger` first

### Requirement: Atomic Conventional Commits
Each commit SHALL hold one logical change, staged with explicit paths, with a Conventional Commits subject and body always in international English (UK), committed with `git commit -F`; `CHANGELOG.md` SHALL travel in the last commit of the series. The message SHALL be checked against the staged diff first.

#### Scenario: Mixed changes
- **WHEN** the working tree holds a fix and an unrelated documentation change
- **THEN** they become two commits, and the changelog goes with the last one

#### Scenario: One file split across commits
- **WHEN** the changelog skill reports that a file carries hunks of several bullets
- **THEN** `/git:commit` stages each group's hunks separately without an interactive mode, and the series stops entirely at its first failure, with nothing pushed

#### Scenario: Repository documented in Spanish
- **WHEN** a repository keeps its changelog, `README.md` and `AGENTS.md` in Spanish Mexican
- **THEN** its commit messages are still in international English (UK)

### Requirement: Per-session edit ledger
Where the agent tool runs plugin hooks, the plugin SHALL keep for each session a private ledger of the files it changes, through file tools or shell commands: whether each file already had uncommitted changes when the session first touched it, and the content the session left. The hooks SHALL never block or break a tool, and old ledgers SHALL be deleted.

#### Scenario: Edits through a shell command
- **WHEN** the session changes a file with a shell command instead of a file tool
- **THEN** the ledger records the file by what changed while the command ran

#### Scenario: Shell command naming another repository
- **WHEN** a shell command run from one repository changes files in another repository whose path it names
- **THEN** the ledger records those files as the session's own

### Requirement: Foreign lines never reach a commit
Before every commit, `/git:commit` SHALL check the index against the session's edit ledger and SHALL NOT commit while a staged hunk is foreign: the session never changed the file, the hunk overlaps changes the file already had when the session first touched it, or it carries a change someone else made after the session. A file SHALL be accepted as staged only at the user's explicit request.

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

### Requirement: Optional orchestrator approval
A repository MAY declare in its agent instructions a commit gate that lists orchestrator sessions. Before each commit, `/git:commit` SHALL send the repository, the staged files and the foreign lines result to the first listed orchestrator it can message, the one on its machine, and SHALL commit and push only after a green answer, one commit per green, reporting the hash; a wait, a red or no answer SHALL mean no commit. A repository without the declaration SHALL see no change.

#### Scenario: Gated repository
- **WHEN** the repository's `AGENTS.md` declares a commit gate and the foreign lines check passes
- **THEN** the session asks the orchestrator, ends its turn, and commits only after the green light, sending back the hash

#### Scenario: Orchestrator on another machine
- **WHEN** none of the listed orchestrators can be messaged from the session's machine
- **THEN** the session stops and asks the user to relay the request, never asks a session that is not listed, and commits nothing without a green

#### Scenario: Repository without a gate
- **WHEN** the repository declares no commit gate
- **THEN** `/git:commit` commits as before, without asking any other session

### Requirement: Old plugin copies are flagged
Every entry script of the plugin SHALL warn once on stderr, without stopping, when it runs from a cached copy that is not the install path the agent tool records, and stay silent when that record is missing. Skills SHALL call scripts only through the paths loaded in the current turn, never through a path remembered from an earlier turn or a summary.

#### Scenario: Session still on an old version
- **WHEN** a session that has not reloaded its plugins runs a script of the previous version
- **THEN** the script works and warns that another version is installed, and the skill asks the user to reload the plugins

#### Scenario: Remembered path after a reload
- **WHEN** the model calls a script through a versioned path it remembers from before the update
- **THEN** the old copy warns that it is not the installed one

### Requirement: One message file per session
`/git:commit` SHALL write each message to `<tmp>/<tool>-<session-id>-commit.txt` for the active agent session (Claude Code, Codex, Copilot CLI or Antigravity), the path the trailer helper prints with `--message-file`; outside an agent session it SHALL use a new `mktemp` file. It SHALL never use a fixed shared file and SHALL delete its file after pushing.

#### Scenario: Two sessions commit at once
- **WHEN** an orchestrating session and a session it started commit in parallel on the same machine
- **THEN** each writes its own message file and neither overwrites the other's

#### Scenario: Commit outside an agent session
- **WHEN** the helper finds no active agent session
- **THEN** the message goes to a new file made with `mktemp` and the commit goes on

### Requirement: Co-author trailer from the active session
Before each commit, `/git:commit` SHALL build the `Co-Authored-By` trailer from the active session's tool, model and effort; when that fails, it SHALL use the attribution the tool supplies, or omit the trailer and say so. It SHALL never copy a trailer from history or another session.

#### Scenario: Model changed mid-session
- **WHEN** the user switches model between two commits
- **THEN** each commit's trailer names the model active when it was made

#### Scenario: Never in a forked context
- **WHEN** `/git:commit` is defined
- **THEN** its frontmatter does not declare `context: fork`: a forked subagent cannot read the main session, so the trailer would name the wrong model or none

#### Scenario: Repository opened through two paths
- **WHEN** the same session has a transcript in two project folders because the repository is reached through a symbolic link and through its real path
- **THEN** the helper reads the most recently written transcript of that session ID and prints the trailer, instead of failing

### Requirement: Push and verify
After the last commit, `/git:commit` SHALL push (setting the upstream on the first push) and show the latest commits and branch status.

#### Scenario: First push of a branch
- **WHEN** the branch has no upstream
- **THEN** the skill runs `git push -u origin HEAD`

### Requirement: Forge facts come from origin
`/git:mr` and `/git:release` SHALL derive platform (`gitlab` or `github`), project, default and current branch, a `dev` branch and fork status from `origin`, never from the forge CLI's default repository; every `gh` command SHALL pass `--repo`. An unknown host SHALL make the skill ask which forge it is.

#### Scenario: Release in a GitHub fork
- **WHEN** a user publishes a release from a fork on GitHub
- **THEN** the tag and release are created in the fork and the upstream repository receives nothing

### Requirement: Merge and pull request preconditions
`/git:mr [target] [draft] [@reviewer ...]` SHALL check that the forge CLI is logged in, the branch differs from the target, the tree is clean and commits are ahead; it SHALL push the branch and, if a request for it is already open, show its link and stop.

#### Scenario: Request already open
- **WHEN** the branch already has an open merge request
- **THEN** the skill shows its link and creates nothing

#### Scenario: Fork with an upstream remote
- **WHEN** the repository has an `upstream` remote
- **THEN** the skill asks whether the request targets the fork or the original repository

### Requirement: Reviewers are never guessed
Reviewers SHALL come from the arguments, then from a reviewers section of the repository's `AGENTS.md` or its `CODEOWNERS` for the changed paths, otherwise from the user, with "no reviewer" as a valid answer; they SHALL never be copied from another repository or an earlier request.

#### Scenario: No reviewers declared
- **WHEN** no argument, `AGENTS.md` section or `CODEOWNERS` entry names a reviewer
- **THEN** the skill asks the user who should review

### Requirement: Request content from real changes
The request title SHALL be in international English (UK): the commit subject, or one Conventional Commits subject summing up several. The description SHALL be in the changelog's language, in the fixed sections of the request description, with the changes traceable to commits or changelog, and only validation that really ran.

#### Scenario: No tests were run
- **WHEN** the branch was not tested
- **THEN** the description does not claim any test

### Requirement: Fixed sections in the request description
The description `/git:mr` writes SHALL carry five brief sections, in this order and with fixed titles in the changelog's language, never mixed: what it does and why, with the reason always stated; the changes; what happens on merge; the validation; and the risk with the way to revert. A section with nothing to say SHALL keep its title and one line saying so.

#### Scenario: What the merge sets off
- **WHEN** merging the request runs a job, interrupts a service, leaves work pending or asks something of whoever merges
- **THEN** the section about the merge says each of them

#### Scenario: Nothing happens on merge
- **WHEN** merging the request runs nothing, interrupts nothing and leaves nothing pending
- **THEN** the section about the merge says so in one line, and is not dropped

#### Scenario: Something was not tested
- **WHEN** part of the change could not be tested before merging
- **THEN** the validation section names it apart from the checks that ran

#### Scenario: Changelog in a regional language
- **WHEN** the repository keeps its changelog in `{REGION_LANGUAGE}`
- **THEN** the five section titles and the description are in that language, and the request title stays in international English (UK)

#### Scenario: Throwaway draft
- **WHEN** a draft request is opened only to try something and will be closed without merging
- **THEN** it may go without the sections

### Requirement: Limited authority of the request skill
`/git:mr` SHALL only push the branch and open the request; it SHALL NOT merge, approve, close or notify anyone about it.

#### Scenario: Request opened
- **WHEN** the request is created
- **THEN** the skill reports its link, title and reviewers and stops

### Requirement: Pull request check
`/git:pr-check [base]` SHALL run the plugin's check script on the commits between the base and `HEAD` and report every failed gate: Conventional Commits subjects in international English (UK), a co-author trailer, no fixup commits, `CHANGELOG.md` changed only in the last commit with an insert-only diff in canonical format, and no stray files. It SHALL review atomicity and identity by hand and SHALL NOT fix or push anything unless asked.

#### Scenario: Changelog edited in the middle of a series
- **WHEN** a branch changes `CHANGELOG.md` in a commit that is not the last one
- **THEN** the check fails and names that commit

#### Scenario: Same check in CI
- **WHEN** a merge or pull request is opened on a repository that adopted the check
- **THEN** its CI runs the same script from a pinned version of the marketplace, with the title and description passed as data, never interpolated into the job

### Requirement: Strict release version
`/git:release` SHALL take exactly one version matching `^v[0-9]+\.[0-9]+\.[0-9]+$` and stop to ask for it otherwise.

#### Scenario: Version without prefix
- **WHEN** the user runs `/git:release 1.2.0`
- **THEN** the skill asks for `v1.2.0` and publishes nothing

### Requirement: Release preconditions
Before publishing, the tree SHALL be clean on the source branch (`dev` if it exists, otherwise the default branch), in sync with `origin`; every existing `v*` tag SHALL be `vX.Y.Z` with no duplicates, every release SHALL point to a tag, and the version SHALL be unused as tag or release.

#### Scenario: Version already tagged
- **WHEN** the requested tag exists locally or on `origin`
- **THEN** the skill stops and reports it

### Requirement: Version checked against the changes
The skill SHALL compare the requested bump with the commits and changelog entries since the previous tag (its date taken in the changelog's own zone): any breaking change requires MAJOR (MINOR while `0.x`), any feature at least MINOR, otherwise PATCH; a smaller or unexplained larger bump SHALL be questioned before publishing.

#### Scenario: Feature released as a patch
- **WHEN** the range holds a `feat` commit and the user asks for a PATCH version
- **THEN** the skill warns and asks before publishing

### Requirement: Annotated tag and release notes from real changes
The skill SHALL fast-forward the default branch from `dev` when it exists, create and push an annotated `vX.Y.Z` tag, and create or update the release named `vX.Y.Z — <descriptor>` with notes in the changelog's language, each item traceable to a changelog entry or commit.

#### Scenario: Release published
- **WHEN** the release is created
- **THEN** the skill verifies the remote tag and the release name and notes, and reports the link

#### Scenario: First own release of a fork
- **WHEN** the previous tag comes from the upstream repository
- **THEN** the notes say this is the fork's first own release

### Requirement: The licence file
`/git:license` SHALL write `LICENSE` with a licence from `{LICENCES}`, the current year and `{LICENCE_HOLDER}`, after showing a plan of the file's state (missing, same, differs, other licence); replacing a differing or other licence SHALL require the user's approval.

#### Scenario: Licence from an earlier year
- **WHEN** `LICENSE` holds the same licence with last year's date
- **THEN** the skill shows the difference and replaces it only after approval

### Requirement: Licence choice follows the project mode
In a `corporate` instance, `{LICENCES}` SHALL hold exactly one licence, which the skill applies without asking. In a `personal` instance, the skill SHALL keep the licence a repository already has when it is in `{LICENCES}`, and otherwise ask per repository among `{LICENCES}`, the first one being the default.

#### Scenario: Corporate repository
- **WHEN** `/git:license` runs in a corporate instance whose `{LICENCES}` is `MIT`
- **THEN** it applies MIT without asking which licence to use

#### Scenario: New personal repository
- **WHEN** a personal instance allows `GPL-3.0-or-later` and `MIT`, in that order, and the repository has no licence
- **THEN** the skill asks which one to apply, with GPLv3 offered as the default

#### Scenario: Personal repository that already has an allowed licence
- **WHEN** a personal repository already carries GPLv3 and GPLv3 is in `{LICENCES}`
- **THEN** the skill keeps GPLv3 and only updates the year and holder if needed

### Requirement: Licence footer between markers
The skill SHALL write the licence footer, crediting the author from the profile (with job title and company in a `corporate` instance, the name only in a `personal` one), between `<!-- licence:start -->` and `<!-- licence:end -->` in `README.md` and every `README.<lang>.md`, in `{LICENCE_FOOTER_LANGUAGE}` unless the user asks for another, changing nothing outside the markers.

#### Scenario: README with an unmarked footer
- **WHEN** a README already has credit lines without markers
- **THEN** the skill shows them and moves them into the marked block only after approval

### Requirement: Licence only for the owner's repositories
`/git:license` SHALL check that `origin` is under `{ORG_NAMESPACES}` on `{GIT_HOST_DOMAIN}` (the company's groups, or the person's own namespace), or ask the user to confirm the repository belongs to `{ORG}`; a `corporate` instance SHALL NOT apply the company's licence to personal projects.

#### Scenario: Personal repository in a corporate instance
- **WHEN** the repository's origin is outside `{ORG_NAMESPACES}` and the user does not confirm it belongs to `{ORG}`
- **THEN** nothing is written

#### Scenario: Personal instance
- **WHEN** the owner of a personal instance licenses a repository under their own namespace
- **THEN** `LICENSE` carries their licence and their name as holder
