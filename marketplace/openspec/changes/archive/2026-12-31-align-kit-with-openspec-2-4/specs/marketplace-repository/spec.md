# Spec Delta

## ADDED Requirements

### Requirement: Changes are worked through OpenSpec
Every change to a plugin, a script or the CI SHALL be an OpenSpec change worked with OpenSpec's own skills, in this order: propose, apply, verify and archive. The repository SHALL carry those skills, the verification one included, and `AGENTS.md` SHALL state the order. A change that only touches the README, its translations, `TODO.md` or `CHANGELOG.md` MAY go without one.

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
