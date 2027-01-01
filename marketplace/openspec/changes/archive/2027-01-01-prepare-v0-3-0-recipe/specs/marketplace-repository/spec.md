# Spec Delta

## ADDED Requirements

### Requirement: External CI actions are pinned by commit
Every external action or shared component a CI job uses SHALL be referenced by its full commit hash, with the version it corresponds to in a comment beside it. A tag or a branch SHALL NOT be used, because its owner can move it to other code.

#### Scenario: Action referenced by tag
- **WHEN** a workflow of the kit references an action by tag or branch
- **THEN** the origin's check of the kit fails and names the line

#### Scenario: Action raised to a new version
- **WHEN** an action is raised to a new version
- **THEN** the same change replaces the hash and the version in the comment

## MODIFIED Requirements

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
