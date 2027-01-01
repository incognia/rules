# marketplace-repository Specification

## Purpose

Defines the repository of a Claude Code plugin marketplace for any organisation: its catalogue, the layout and manifest of each plugin, semantic versioning per plugin, validation, installation and updates, ownership and review, and the optional generated catalogue page.

## Requirements

### Requirement: Dedicated marketplace repository
Each instance SHALL build its marketplace in a new repository of its own on `{GIT_HOST}`. The origin repository, `{ORIGIN_URL}` at `{ORIGIN_REF}`, and the reference instance are references only: their specs, kit, skills and plugins are copied or consulted, and nothing of the instance is built or committed in them.

#### Scenario: Starting an instance
- **WHEN** an organisation starts its marketplace from these specs
- **THEN** it creates a new repository, copies the kit and the change into it and works every task there, and the origin's `marketplace/` folder stays unchanged

#### Scenario: Consulting the reference instance
- **WHEN** a task needs to see how the reference instance solved something
- **THEN** it reads that repository as an example and writes its own files in the new repository, with no commit or branch in the reference instance

#### Scenario: Starting from a fork of the origin
- **WHEN** an organisation keeps its own fork of the origin
- **THEN** it sets `{ORIGIN_URL}` to the fork, and no other part of the recipe has to be edited to start from it

### Requirement: Marketplace catalogue
The repository SHALL hold its catalogue at `.claude-plugin/marketplace.json` with `name` set to `{MARKETPLACE}`, a `description` in every `{DESCRIPTION_LANGUAGES}`, an `owner` naming `{ORG}`, and a `plugins` list with one entry per published plugin.

#### Scenario: Adding the marketplace
- **WHEN** a member runs `/plugin marketplace add {MARKETPLACE_URL}`
- **THEN** Claude Code registers a marketplace named `{MARKETPLACE}` that lists every plugin of the catalogue

#### Scenario: Installing a plugin
- **WHEN** a member runs `/plugin install git@{MARKETPLACE}`
- **THEN** the `git` plugin is installed from the folder its catalogue entry points to

### Requirement: Plugin set
The catalogue SHALL always include the `git` and `ai` plugins, and SHALL include each optional plugin (`sdd`, `llm`, `security`, `provision`) only when the instance selects it in `{PLUGINS}`.

#### Scenario: Instance without a control plane
- **WHEN** an instance leaves `provision` out of `{PLUGINS}`
- **THEN** the repository has no `plugins/provision/` folder and no catalogue entry for it, and the other plugins work without it

### Requirement: Format gate
Before any plugin is built, the instance SHALL declare `{FORMAT_MODE}`: `multinational` (UTC dates, changelogs in international English, UK), recommended when teams span more than one time zone, or `regional` (dates in `{LOCAL_TZ}`, changelogs in `{REGION_LANGUAGE}`) for one region. The `git` plugin SHALL ship the declared mode in a data file its skills read.

#### Scenario: Organisation in one country
- **WHEN** an organisation whose teams all work in Mexico builds its marketplace
- **THEN** it declares `regional` with `{LOCAL_TZ}` set to `CST6` and `{REGION_LANGUAGE}` set to Spanish Mexican, and `/git:changelogger` becomes the default changelog skill

#### Scenario: Teams in several time zones
- **WHEN** an organisation has teams in Mexico and in a country with daylight saving
- **THEN** it declares `multinational`, and `/git:changelog` with UTC dates becomes the default changelog skill

#### Scenario: Mode not declared
- **WHEN** the parameters leave `{FORMAT_MODE}` empty
- **THEN** the build does not start: the `git` plugin's data file cannot be written and every later task waits for the decision

#### Scenario: Commits in a regional instance
- **WHEN** a regional instance keeps its changelog, `README.md` and `AGENTS.md` in Spanish Mexican
- **THEN** its commit messages and request titles are still in international English (UK); the format gate never changes the language of commits

### Requirement: Project gate
Before any plugin is built, the instance SHALL declare `{PROJECT_MODE}`: `corporate`, for a company whose profiles carry `{COMPANY_FIELDS}`, commit emails limited to `{EMAIL_DOMAINS}` and the company's licence, or `personal`, for one person with a flat profile, any email they own and their own licence. The `git` plugin SHALL ship it with `{FORMAT_MODE}`.

#### Scenario: Company marketplace
- **WHEN** a company builds its marketplace
- **THEN** it declares `corporate`, sets `{ORG}` and `{LICENCE_HOLDER}` to the company, and `/git:init` asks each user for their team, role, job title and email signature

#### Scenario: Personal marketplace
- **WHEN** one person builds a marketplace for their own projects
- **THEN** it declares `personal`, `{ORG}` is that person, and no form asks for company data or limits the email domain

#### Scenario: Mode not declared
- **WHEN** the parameters leave `{PROJECT_MODE}` empty
- **THEN** the build does not start until it is declared

### Requirement: Catalogue entries use relative sources
Each catalogue entry SHALL set `"source": "./plugins/<plugin>"`, a `name` equal to the plugin folder and to the `name` in its `plugin.json`, a `description` and `tags`. An entry SHALL NOT carry a `version`.

#### Scenario: Registering a new plugin
- **WHEN** a plugin `<name>` is added to the catalogue
- **THEN** its entry has `"source": "./plugins/<name>"`, the name `<name>` and no `version` field

### Requirement: Plugin layout
Each plugin SHALL live in `plugins/<plugin>/` with `.claude-plugin/plugin.json`, a `README.md` and one `skills/<skill>/SKILL.md` per skill; helpers go in `scripts/` and reference material in `references/`. A plugin SHALL NOT have a top-level `bin/`.

#### Scenario: Plugin with helpers
- **WHEN** a skill needs a helper script
- **THEN** the script lives in `plugins/<plugin>/scripts/` and the skill calls it as `${CLAUDE_PLUGIN_ROOT}/scripts/<script>`

#### Scenario: Helper path inside Bash
- **WHEN** a skill body runs a helper through the Bash tool
- **THEN** the command uses the `${CLAUDE_PLUGIN_ROOT}` path substituted in the skill body and never relies on it as an environment variable of the shell

#### Scenario: Reference material
- **WHEN** a skill needs a file from its plugin's `references/`
- **THEN** its body tells the agent to read `${CLAUDE_PLUGIN_ROOT}/references/<file>.md`, never a relative Markdown link, which does not resolve inside an installed skill

### Requirement: Plugin manifest
Each `plugin.json` SHALL declare `name`, `version` (semantic versioning, `MAJOR.MINOR.PATCH`), `description` in every `{DESCRIPTION_LANGUAGES}`, `license` set to the marketplace's own licence (the first of `{LICENCES}`) and `author`.

#### Scenario: Manifest of a new plugin
- **WHEN** a plugin is created
- **THEN** its `plugin.json` has the five fields and its version starts at `0.1.0`

### Requirement: Version bump on every release
A plugin's `version` SHALL live only in its `plugin.json` and SHALL change in every release of that plugin, because users only receive an update when the version changes.

#### Scenario: Change without a bump
- **WHEN** a change alters a plugin's skills, scripts or references and leaves its `version` unchanged
- **THEN** the review rejects it until the version is bumped

### Requirement: Semantic versioning per plugin
Each plugin SHALL be versioned on its own: MAJOR for a removed or renamed skill or an incompatible argument or output change, MINOR for a new skill or behaviour, PATCH for fixes and documentation. While a plugin is at `0.x`, an incompatible change bumps MINOR.

#### Scenario: New skill in a plugin
- **WHEN** a skill is added to a plugin at `0.6.0`
- **THEN** the plugin is released as `0.7.0` and no other plugin's version changes

#### Scenario: Fix in a script
- **WHEN** only a bug in a helper script is fixed in a plugin at `0.3.0`
- **THEN** the plugin is released as `0.3.1`

### Requirement: Retiring skills and plugins
A skill or plugin SHALL be announced as deprecated for at least one MINOR release before it is removed: its description says so and names its replacement, and its `CHANGELOG.md` entry records the notice. The removal is a MAJOR release of the plugin (MINOR while `0.x`). Removing a plugin deletes its folder and its catalogue entry in one reviewed change, and the README says how to uninstall it.

#### Scenario: Skill replaced by another
- **WHEN** a skill is superseded by a new one in a plugin at `1.4.0`
- **THEN** `1.5.0` ships both, with the old one marked deprecated and pointing to the new one, and the old one is removed no earlier than `2.0.0`

#### Scenario: Plugin retired
- **WHEN** a plugin is removed from the marketplace
- **THEN** its folder and catalogue entry go in the same change and the README tells members to run `/plugin uninstall <plugin>@{MARKETPLACE}`

### Requirement: Skills are invoked with their plugin prefix
Every skill SHALL be invoked as `/<plugin>:<skill>`; a skill name SHALL NOT repeat its plugin name, and no skill is offered without the prefix.

#### Scenario: Commit skill
- **WHEN** a user wants the commit workflow of the `git` plugin
- **THEN** they run `/git:commit`, not `/commit` or `/git:git-commit`

### Requirement: Skill frontmatter
Each `SKILL.md` SHALL start with frontmatter holding `name` and a `description` in every `{DESCRIPTION_LANGUAGES}` that includes a usage line when the skill takes arguments; `argument-hint` SHALL describe the arguments. A skill SHALL run in a forked context only when it needs no conversation history.

#### Scenario: Skill with arguments
- **WHEN** a skill takes a version argument
- **THEN** its description ends each language's summary with its usage, for example `Usage: /git:release vX.Y.Z`

#### Scenario: Skill that gathers everything from the repository
- **WHEN** a skill reads all its input from the repository, such as a changelog skill
- **THEN** it may declare `context: fork` and reports back to the main session, which relays the result in the user's language

### Requirement: Multilingual descriptions
The `description` of every plugin, catalogue entry and skill SHALL carry a brief summary in each of `{DESCRIPTION_LANGUAGES}`: `EN: … ES: …` style labels for skills, and `English summary / resumen en español` style for plugins and entries.

#### Scenario: Description check
- **WHEN** a plugin or skill is added or its behaviour changes
- **THEN** its description is updated in every language of `{DESCRIPTION_LANGUAGES}` in the same commit

### Requirement: Mandatory validation
`claude plugin validate .` and `claude plugin validate ./plugins/<plugin>` for each changed plugin SHALL pass before every commit, and the same validation SHALL run in the CI of `{GIT_HOST}` (a `.gitlab-ci.yml` job or a GitHub Actions workflow) on every merge or pull request.

#### Scenario: Invalid manifest
- **WHEN** a change leaves a `plugin.json` or the catalogue invalid
- **THEN** the validation fails and the change is neither committed nor merged

### Requirement: Repository documents
The repository root SHALL hold `README.md`, its translations, `CONTRIBUTING.md`, `AGENTS.md` with a `CLAUDE.md` that imports it, `TODO.md`, `CHANGELOG.md` and `LICENSE` (the first of `{LICENCES}`, `{LICENCE_HOLDER}`), plus a `.gitignore` that excludes secrets, caches and generated output.

#### Scenario: New contributor
- **WHEN** someone wants to publish a plugin
- **THEN** `CONTRIBUTING.md` tells them the layout, the manifest fields, the description languages, the version rule, the validation commands and the Git workflow

### Requirement: README covers installation and the plugin table
`README.md` SHALL document how to add the marketplace and install each plugin, the access requirements, updates, adding it to a team repository, the layout, contributing, security, and a table with each plugin's owner team, version and skills.

#### Scenario: Plugin release
- **WHEN** a plugin's version changes
- **THEN** its row in the README table shows the new version and skills in `README.md` and every translation, in the same commit

### Requirement: Installation over SSH without prompts
The README SHALL state that members install with their own Git credentials over SSH, that every machine needs a key with read access that loads without a prompt and the forge host in `known_hosts`, and SHALL give a non-interactive access check.

#### Scenario: Checking access before installing
- **WHEN** a member runs `git -c core.askPass= ls-remote {MARKETPLACE_URL} HEAD`
- **THEN** it either prints a commit or fails without prompting, telling them whether installation will work

#### Scenario: Machine with a read-only deploy key
- **WHEN** a machine reads the marketplace through a deploy key instead of the member's own key
- **THEN** the README shows an SSH host alias in `~/.ssh/config` that pins that key, and the marketplace URL written with that alias

### Requirement: Team repositories can declare the marketplace
The README SHALL document `claude plugin marketplace add {MARKETPLACE_URL} --scope project`, which writes the entry to the repository's `.claude/settings.json` so whoever clones and trusts the repository sees the marketplace.

#### Scenario: Shared team repository
- **WHEN** a team commits the `.claude/settings.json` written by that command
- **THEN** a member who clones the repository and trusts the folder is offered the marketplace

### Requirement: Updates are documented
The README SHALL state that automatic updates are off for private marketplaces, how to turn them on or update by hand (`/plugin marketplace update {MARKETPLACE}`), that an open session keeps its version until `/reload-plugins` or a new session, and that each plugin is installed once on every machine before it can be updated.

#### Scenario: New plugin version published
- **WHEN** a member wants the version just released
- **THEN** the README tells them to update the marketplace and reload plugins or start a new session

#### Scenario: Plugin never installed on this machine
- **WHEN** a member runs `claude plugin update <plugin>@{MARKETPLACE}` on a machine where that plugin was never installed
- **THEN** the README explains that it fails with "is not installed" and that plugins are installed one by one on each machine

### Requirement: Ownership and review
In a `corporate` instance, each plugin SHALL belong to one of `{TEAMS}`, every change SHALL go through a reviewed merge or pull request, and a team SHALL NOT change another team's plugin without that team's review; once more than one team publishes, `CODEOWNERS` SHALL map each plugin folder to its team. A `personal` instance has one owner and no team rules.

#### Scenario: Change to another team's plugin
- **WHEN** a member of one team changes a plugin owned by another in a corporate instance
- **THEN** the change waits for a review by the owning team

#### Scenario: Personal instance
- **WHEN** the owner of a personal instance changes a plugin
- **THEN** no team review or `CODEOWNERS` entry is required

### Requirement: No secrets or large binaries in the repository
The repository SHALL NOT contain tokens, passwords, private keys or Git LFS objects; skills read secrets at run time as `cross-cutting-rules` defines.

#### Scenario: Plugin that needs a token
- **WHEN** a skill needs an API token
- **THEN** the token comes from `{SECRET_STORE}` or a per-user file under `{CONFIG_DIR}`, and nothing in the repository holds it

### Requirement: Generated catalogue page
When `{CATALOGUE}` is enabled, a CI job SHALL build a static page from the catalogue, the manifests and the skill frontmatter on every change of the default branch, in `{DESCRIPTION_LANGUAGES}`, and SHALL never commit its output; right-to-left translations are linked, not embedded.

#### Scenario: Plugin version bumped
- **WHEN** a release of a plugin reaches the default branch
- **THEN** the next deployment of the page shows the new version without anyone editing the page

#### Scenario: Isolated build
- **WHEN** the page is built
- **THEN** it runs on a runner with no access to the organisation's internal network

### Requirement: CI images are glibc-based slim images
CI jobs of the marketplace, and images a plugin runs, SHALL start from a glibc-based slim image (for example `python:<version>-slim` or `debian:<release>-slim`), not from a musl-based one, with an explicit version and pinned by digest. The only exception is the client image of the job that builds the CI image, also pinned by digest.

#### Scenario: New CI job
- **WHEN** a CI job is added to the marketplace
- **THEN** its image is a versioned glibc-based slim image, referenced by digest

#### Scenario: Client of the build job
- **WHEN** the job that builds the CI image runs in a container client image based on musl
- **THEN** no check runs in that image and nothing of it is copied into the CI image

### Requirement: CI jobs download nothing when they run
No CI job of the marketplace, except the one that builds its CI image, SHALL install or download a tool when it runs: its tools SHALL already be in the CI image, taken by digest from `{CI_REGISTRY}`. `{GIT_HOST}` and `{CI_REGISTRY}` SHALL be the only services such a job depends on.

#### Scenario: Documentation-only change
- **WHEN** CI runs for a change that touches only documentation
- **THEN** no job installs a package or downloads a binary, and each one pulls only its image

#### Scenario: Public package registry down
- **WHEN** the registry that publishes one of the tools is unavailable
- **THEN** the checks still run and their result does not change

### Requirement: CI image built from pinned pieces
The repository SHALL define its CI image from bases pinned by digest and tools pinned by version and checksum. Only a job of the default branch SHALL build it, on `{CI_BUILD_RUNNER}`, when the definition changes or on demand, and SHALL push it to `{CI_REGISTRY}` and print its digest. The other jobs SHALL run on `{CI_RUNNER}`.

#### Scenario: Image build fails
- **WHEN** the build of a new image fails, or nobody has run it
- **THEN** the other jobs keep running with the digest they already pin, and no change is blocked by it

#### Scenario: Tool version raised
- **WHEN** a tool of the image is raised to a new version
- **THEN** the definition changes first, the image is built on the default branch, and a later change raises the digest the jobs use

#### Scenario: New marketplace
- **WHEN** a marketplace is started from the kit and its image does not exist yet
- **THEN** its first change brings the definition and the build job, and the second one brings the checks with the digest that build printed

### Requirement: External CI actions are pinned by commit
Every external action or shared component a CI job uses SHALL be referenced by its full commit hash, with the version it corresponds to in a comment beside it. A tag or a branch SHALL NOT be used, because its owner can move it to other code.

#### Scenario: Action referenced by tag
- **WHEN** a workflow of the kit references an action by tag or branch
- **THEN** the origin's check of the kit fails and names the line

#### Scenario: Action raised to a new version
- **WHEN** an action is raised to a new version
- **THEN** the same change replaces the hash and the version in the comment

### Requirement: Blocking checks are justified in writing
Every CI check that can block a merge SHALL state, beside its definition, the risk it prevents, the services it depends on and what happens when they are unavailable. A check without that statement SHALL NOT block.

#### Scenario: New blocking check
- **WHEN** someone adds a CI job that can block a merge
- **THEN** the same change states its risk, its dependencies and what happens if they fail

### Requirement: Changes are worked through OpenSpec
In `corporate` mode, every change to a plugin, a script or the CI SHALL be an OpenSpec change worked with OpenSpec's own skills, in this order: propose, apply, verify and archive; the repository SHALL carry those skills, the verification one included, and `AGENTS.md` SHALL state the order. A change that only touches the README, its translations, `TODO.md` or `CHANGELOG.md` MAY go without one. In `personal` mode this is optional.

#### Scenario: Change resumed in another session
- **WHEN** an agent takes up a change that another session started
- **THEN** it loads the apply skill before touching the code, and does not work from the task list alone

#### Scenario: Implementation differs from the specs
- **WHEN** the verification finds that what was built does not meet a requirement
- **THEN** the change is not archived until the code or the plan is corrected

#### Scenario: Format check passes
- **WHEN** `openspec validate --strict` passes
- **THEN** the change still needs its verification, because that command only checks the format

#### Scenario: New contributor's machine
- **WHEN** someone clones the marketplace and opens it with a coding agent the repository supports
- **THEN** the OpenSpec skills are already in the repository, with nothing to install in their home folder

#### Scenario: Personal marketplace
- **WHEN** a `personal` instance does not adopt this workflow
- **THEN** its repository carries no OpenSpec skills, its `AGENTS.md` does not ask for them, and changes made after the bootstrap need no OpenSpec change

### Requirement: The marketplace follows its own Git workflow
Changes to the marketplace SHALL be recorded with the changelog skill of its `{FORMAT_MODE}` and committed with `/git:commit`, using the plugin name as the Conventional Commits scope when a change touches one plugin.

#### Scenario: Release of the security plugin in a multinational instance
- **WHEN** a feature of the `security` plugin is committed in an instance whose mode is `multinational`
- **THEN** the commit subject starts with `feat(security):` and `CHANGELOG.md` has a matching bullet under the UTC date

#### Scenario: Regional instance
- **WHEN** the same change is committed in an instance whose mode is `regional`
- **THEN** the bullet is in `{REGION_LANGUAGE}` under the date in `{LOCAL_TZ}`, and the commit subject is still in international English (UK)
