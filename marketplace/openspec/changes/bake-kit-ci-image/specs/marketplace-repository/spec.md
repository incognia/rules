## ADDED Requirements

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

### Requirement: Blocking checks are justified in writing
Every CI check that can block a merge SHALL state, beside its definition, the risk it prevents, the services it depends on and what happens when they are unavailable. A check without that statement SHALL NOT block.

#### Scenario: New blocking check
- **WHEN** someone adds a CI job that can block a merge
- **THEN** the same change states its risk, its dependencies and what happens if they fail

## MODIFIED Requirements

### Requirement: CI images are glibc-based slim images
CI jobs of the marketplace, and images a plugin runs, SHALL start from a glibc-based slim image (for example `python:<version>-slim` or `debian:<release>-slim`), not from a musl-based one, with an explicit version and pinned by digest. The only exception is the client image of the job that builds the CI image, also pinned by digest.

#### Scenario: New CI job
- **WHEN** a CI job is added to the marketplace
- **THEN** its image is a versioned glibc-based slim image, referenced by digest

#### Scenario: Client of the build job
- **WHEN** the job that builds the CI image runs in a container client image based on musl
- **THEN** no check runs in that image and nothing of it is copied into the CI image
