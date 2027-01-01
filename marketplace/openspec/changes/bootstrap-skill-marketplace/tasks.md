# Tasks

"Origin" paths below are files of the public `rules` repository,
`{ORIGIN_URL}`, at the tag recorded as `{ORIGIN_REF}`.

Licence of the origin: only `marketplace/` (these specs and the starter kit) is MIT. The other
origin files named below (skills, CoTs, rulesets and scripts such as `scripts/commit_trailer.py`
or `scripts/check-pr.sh`) are GPLv3. An instance whose own licence is GPLv3 may copy and adapt
them; an instance under MIT or another licence uses them only as a description of the behaviour
and writes its own implementation from these specs.

Personal data of the origin: those files serve one person, so some hold that person's values.
Whoever ports one replaces every name, email, account, key name, time zone, `~/rules/` path and
technology of the author's stack with the instance's parameter, and searches the result for them
before committing it. The tasks below name the known cases.

## 1. Parameters

- [ ] 1.0 **Project gate:** choose `{PROJECT_MODE}`: `corporate` (company data in every profile: `{COMPANY_FIELDS}`, `{EMAIL_DOMAINS}`, the company's licence and `{TEAMS}`) or `personal` (flat profile, any email the owner has, their own licence). No later task starts until it is recorded
- [ ] 1.1 **Format gate:** choose `{FORMAT_MODE}`: `multinational` (UTC, recommended when teams span time zones) or `regional` (for example Mexico: `{LOCAL_TZ}` `CST6`, `{REGION_LANGUAGE}` Spanish Mexican). Commits stay in international English (UK) in both. No later task starts until it is recorded
- [ ] 1.2 Fill the parameter table of `design.md` with the instance's values (`{ORIGIN_URL}`, `{ORIGIN_REF}`, `{ORG}`, `{MARKETPLACE}`, `{GIT_HOST}`, `{EMAIL_DOMAINS}`, languages, `{LOCAL_TZ}`, `{LICENCES}`, `{CONFIG_DIR}`, `{ENV_PREFIX}`, `{PYTHON_MINIMUMS}` and the rest); in `corporate` mode `{LICENCES}` holds exactly one licence
- [ ] 1.3 Choose `{PLUGINS}` and delete the delta specs and tasks of the optional plugins the instance leaves out
- [ ] 1.4 Check the current Python security releases and set `{PYTHON_MINIMUMS}` from them, never from this table's example
- [ ] 1.5 Run `openspec validate --strict` on the instantiated change

## 2. Repository skeleton

- [ ] 2.0 Create a new, dedicated repository for the marketplace on `{GIT_HOST}` (every later task runs there, never in the origin `rules` repository or in the reference instance's repository) and set the maintainer's identity and SSH remote, until `/git:init` exists, with the origin's `.agents/skills/git-init/SKILL.md`, `cot/git_init.md`, `rulesets/GIT.md` and `scripts/git-init-context.sh` (the script hard-codes the author's name, two emails, forge accounts and default keys for its personal and corporate contexts: replace them all with the maintainer's own)
- [ ] 2.1 Copy into it the origin's starter kit (`marketplace/kit/`, MIT like all of `marketplace/`, so a corporate instance can use it; `marketplace/kit/README.md` explains it): `kit/skeleton/` as the repository root (`.claude-plugin/marketplace.json`, the example plugin with the inline skill `hello`, the forked skill `report`, `scripts/` and `references/`, `scripts/python_check.py`, `tests/`, `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`, `RELEASING.md`, `README.md` and `.gitignore`), then remove or rename the example plugin. Only `kit/skeleton/` is copied as is; `kit/templates/` and `kit/ci/` are taken piece by piece in tasks 2.7, 4.4 and 10.2. Then set OpenSpec up as `{PROJECT_MODE}` asks. `corporate`, or a `personal` instance that adopts the workflow: with its skills in the repository, the verification one included (`openspec init --tools claude --scope project .`, after the profile commands of the origin's `marketplace/README.md`), committing `.agents/skills/`, `.claude/skills/` and `openspec/config.yaml`. Any other `personal` instance: `openspec init --tools none .`, with no skills, only to work this change
- [ ] 2.2 Add `LICENSE` (the first of `{LICENCES}`, `{LICENCE_HOLDER}`; the kit ships none, because it depends on the instance) and check that the kit's `.gitignore` excludes environment files, keys, Python caches, editor files and the generated catalogue output
- [ ] 2.3 Adapt the kit's `.claude-plugin/marketplace.json`: `name` `{MARKETPLACE}`, the multilingual description and `owner`; keep the example plugin's entry until the first real plugin replaces it (task 4.1)
- [ ] 2.4 Fill the placeholders of the kit's `AGENTS.md` (what the repository is, plugin rules, languages, Git workflow, parameters), leave its section on OpenSpec as it is in `corporate` mode (a `personal` instance that does not adopt the workflow deletes it and its line in `CONTRIBUTING.md`), and keep its `CLAUDE.md` holding only `@AGENTS.md`
- [ ] 2.5 Adapt the kit's `CONTRIBUTING.md` and `RELEASING.md`: layout, manifest fields, description languages, version rule, validation commands, documentation languages, Git workflow, review and security
- [ ] 2.6 Complete the kit's `README.md` in `{DOC_LANGUAGE}`: installation, access check, updates, team-repository scope, plugin table, layout, contributing and security; then one `README.<lang>.md` per `{DOC_TRANSLATIONS}` with the same structure
- [ ] 2.7 Create `TODO.md` (the kit ships none), and `CHANGELOG.md` from the kit's `templates/CHANGELOG.multinational.md` or `templates/CHANGELOG.regional.md`, as `{FORMAT_MODE}` declares (UTC or `{LOCAL_TZ}`)
- [ ] 2.8 Run `claude plugin validate .`

## 3. Shared rules

- [ ] 3.1 Adapt the kit's `scripts/python_check.py`: minimums per branch from task 1.4, exit code `10`, fix-it message (with the macOS system-Python case), `{ENV_PREFIX}ALLOW_PYTHON` escape hatch, importable by old interpreters; keep its `tests/` passing
- [ ] 3.2 Test it on an end-of-life interpreter, on each supported branch below and at its minimum, and on a newer branch
- [ ] 3.3 Document in `AGENTS.md` and `CONTRIBUTING.md` the rules of `cross-cutting-rules`: secrets, conversation language, README synchronisation, non-interactive commands, confirmation before outward actions

## 4. `git` plugin

- [ ] 4.1 Create `plugins/git/` with `plugin.json` (`0.1.0`), `README.md` and a copy of `python_check.py`; register it in the catalogue
- [ ] 4.2 Write `scripts/profile.py`: `detect`, `save`, `show`, `verify` (exit `0`, `1`, `2`), `keygen` and `open-keys-page`, with the profile shape of `{PROJECT_MODE}` (company fields and email allow-list only in `corporate`), one key per forge host, the identities-only key check on each host, ed25519 for every generated key and a non-blocking recommendation for RSA, ECDSA or DSA keys
- [ ] 4.3 Write `scripts/git-init.sh` (repository-level identity, `core.sshCommand`, branch, SSH-only `origin`) and the `/git:init` skill with its two-step form, the key check against the target remote's host, key creation and registration guide
- [ ] 4.4 Write the plugin's instance data file (`scripts/instance.json`, from the kit's `templates/instance.corporate.json` or `templates/instance.personal.json`, with the keys `project_mode`, `org`, `org_namespaces` (`{ORG_NAMESPACES}`, for `/git:license`), `forge_host` (`{GIT_HOST_DOMAIN}`, the forge of the profile's main key), `licence_holder`, `licences` (SPDX list, first one the default), `licence_footer_language` (`{LICENCE_FOOTER_LANGUAGE}`), `email_domains`, `company_fields`, `format_mode`, `local_tz` and `region_language`) that the profile, licence and changelog skills read
- [ ] 4.5 Write the `/git:changelog` skill (UTC, international English (UK), deterministic modes, insert-only edits, forked context, format gate in create mode)
- [ ] 4.6 Write the `/git:changelogger` skill (`TZ={LOCAL_TZ}` as a POSIX string, repository language, format gate in create mode) and the language reference it reads as `${CLAUDE_PLUGIN_ROOT}/references/<file>.md`, starting from the origin's `.agents/skills/changelogger/SKILL.md`, `cot/changelog.md`, the changelog section of `rulesets/COMMITTING.md` and `rulesets/LINGUISTICS.md` (which already prescribes `TZ=CST6`)
- [ ] 4.7 Test `/git:changelogger` in Git Bash on Windows between 18:00 and 23:59 local time: the entry keeps the local date
- [ ] 4.8 Write `scripts/commit_trailer.py` (four agents, active session only, and `--message-file` printing `<tmp>/<tool>-<session-id>-commit.txt`), starting from the origin's `scripts/commit_trailer.py`; no separate message-file script
- [ ] 4.9 Write the `/git:commit` skill, inline (never `context: fork`), from the origin's `.agents/skills/commit/SKILL.md` and `cot/committing.md`: identity check, changelog gate, atomic plan, message file from the trailer helper or `mktemp` outside an agent session, message checked against the staged diff, push and clean-up
- [ ] 4.9b Write `scripts/commit_guard.py` (`hook`, `check`, `gate`) with the plugin's `hooks/hooks.json` (before and after every file tool and shell command; always exit 0) and its tests: a private per-session ledger of edits, the foreign lines check that `/git:commit` runs before every commit, and the optional commit gate declared in `AGENTS.md`
- [ ] 4.9c Write `scripts/plugin_version.py`, called by every entry script of the plugin: a warning on stderr when the script runs from a cached copy that is not the installed one, silent when the record is missing; and tell the commit and changelog skills to call scripts only through the paths loaded in the current turn
- [ ] 4.10 Write `scripts/forge.py` (`info`, `normalise`; exit `3` on an unknown host) and the `/git:mr` skill for GitLab and GitHub, whose description carries the five fixed sections of the design ("What it does and why", "Changes", "On merge", "Validation", "Risk and how to revert")
- [ ] 4.11 Write the `/git:release` skill: version format, preconditions, tag history, SemVer check, annotated tag, notes from the changelog, fork safety
- [ ] 4.12 Write `scripts/license.py` (`plan`, `apply`, markers, approval exit codes, the choice among `{LICENCES}`) and the `/git:license` skill with the `{ORG_NAMESPACES}` check, from the origin's `.agents/skills/licensing/SKILL.md`, `cot/licensing.md`, `rulesets/LICENSING.md` and `rulesets/ATTRIBUTION.md`
- [ ] 4.12b Write `scripts/check_pr.sh` and the `/git:pr-check` skill from the origin's `scripts/check-pr.sh`, `rulesets/PR_CHECK.md` and `cot/pr_check.md`, with its tests; the origin's check for future changelog dates fixes Mexico City time (`TZ=CST6` and its messages): use UTC or `{LOCAL_TZ}`, as `{FORMAT_MODE}` declares. Document the CI job that runs it from a pinned marketplace version
- [ ] 4.13 Validate the plugin, update the README table and its translations, and record the release in `CHANGELOG.md`
- [ ] 4.14 From here on, commit the marketplace with its own changelog skill (the one of its `{FORMAT_MODE}`) and `/git:commit`

## 5. `ai` plugin

- [ ] 5.1 Create `plugins/ai/` with its manifest, README and the `/ai:init` skill (create, replace a link, ask on own content, migrate, idempotent, no commit)
- [ ] 5.2 Test it on each case of its decision table, including a link checked out on Windows

## 6. `sdd` plugin (if selected)

- [ ] 6.1 Create `plugins/sdd/` with its manifest, README and a copy of `python_check.py`
- [ ] 6.2 Write the rubric in `skills/readiness/references/` from the origin's `rulesets/SDD_READINESS.md` (in Spanish: translate it), `cot/sdd_readiness.md` and `.agents/skills/sdd-readiness/SKILL.md`, replacing the author's stack in the Platform Readiness criteria (Argo CD, Istio, Vault) with the organisation's, and `~/rules/.env` and `~/rules/scripts/` with `{CONFIG_DIR}` and the plugin's own `scripts/`
- [ ] 6.3 Write the `{WIKI}` client and comment builder in `scripts/` (setup check without secrets, post, find the marked thread, reply), starting from the origin's `scripts/atlassian/` (`adf_lib.py`, `find_marked_comment.py`, `confluence-management.sh`), and the `/sdd:readiness` skill
- [ ] 6.4 Test it on a real page through the connector only and with the user's token, including a re-assessment in the same thread

## 7. `llm` plugin (if selected)

- [ ] 7.1 Create `plugins/llm/` with its manifest, README and a copy of `python_check.py`
- [ ] 7.2 Write `scripts/fork_session.py` (`list`, `plan`, `fork`): grouping by repository, path rewriting in every spelling, hand-off packs, `tar` over SSH, SHA-256 verification and the manifest
- [ ] 7.3 Write the `/llm:fork-session` skill and test a real fork, then resume each session on the destination

## 8. `security` plugin (if selected)

- [ ] 8.1 Create `plugins/security/` with its manifest, README and a copy of `python_check.py`
- [ ] 8.2 Write `references/canon.md` from the organisation's security policy, and `references/report-format.md` for `{SECURITY_CHANNEL}`
- [ ] 8.3 Pin the scanner images in `scripts/tools.json`
- [ ] 8.4 Write `scripts/scan.py`: `tools`, `repo`, `image`, `os`, `--on` with a `git bundle`, `summarize` and `ci audit|image`, all producing the same `summary.json`
- [ ] 8.5 Create `{SCAN_CI_PROJECT}` with one job per scanner and a final `summarize` job, on a runner the instance controls
- [ ] 8.6 Write the skills `audit`, `image`, `os`, `java`, `node`, `python` and `cve`
- [ ] 8.7 Test each skill on a real target and each venue (local, worker, CI), including a project that lacks the job-token permission

## 9. `provision` plugin (if selected)

- [ ] 9.1 Create `plugins/provision/` with its manifest, README and a copy of `python_check.py`
- [ ] 9.2 Write the data file (hosts, subnet, machine types, ranges, templates, defaults, choices, regions) with no secret in it
- [ ] 9.3 Write the scan (`scan.py` locally, the read-only part that runs on `{CONTROL_PLANE}`) with its cache, maximum age and exit codes
- [ ] 9.4 Write the owner helper (email, key, forge user, ed25519 key creation, recommendation for older key types, masked password and token dialogs) and the machine helper (options, plan, create, configure, forget)
- [ ] 9.5 Write `/provision:scan` and one skill per machine type whose template exists, starting with the type the instance needs first
- [ ] 9.6 Run a first real provisioning and confirm no secret stayed on the control plane

## 10. CI and catalogue

- [ ] 10.1 Add a CI job that compares every copy of `python_check.py` with `scripts/python_check.py`
- [ ] 10.2 Copy the CI of `{GIT_HOST}` from the kit's `ci/` and fill in its `<placeholders>` with `{CI_RUNNER}`, `{CI_BUILD_RUNNER}` and `{CI_REGISTRY}`, in two merges: the first brings the CI image and the job that builds it (never on a personal computer); the second, the checks on that image, with the digest the build printed. No check downloads a tool, and each one says above it the risk it prevents
- [ ] 10.3 If `{CATALOGUE}` is enabled, write `scripts/build_catalogue.py` and a job that publishes the page from the default branch on an isolated runner
- [ ] 10.4 Turn off the forge's shared fallback runners if the instance's policy requires its own, and put tags on every job

## 11. Verification

- [ ] 11.1 Install every plugin from scratch, one by one, on a clean machine with a member's own SSH key, following only the README; then check that `claude plugin update` works there
- [ ] 11.2 Run `/git:init`, `/git:changelog`, `/git:commit`, `/git:mr` and `/git:release` on a real repository of each forge, a fork included, checking nothing lands upstream
- [ ] 11.3 Run the Git workflow with one member per team and conversation language
- [ ] 11.4 Have a native speaker review each README translation
- [ ] 11.5 Add `CODEOWNERS` once a second team publishes a plugin
- [ ] 11.6 Record open items in `TODO.md` and archive this change
