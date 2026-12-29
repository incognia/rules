# Proposal

## Why

The kit's CI templates download their tools on every run. `ci/gitlab-ci.yaml` installs the
Claude Code CLI with npm, unpinned; `ci/github.yaml` does the same, downloads the Gitleaks
binary and sets up Node.js and Python. Every marketplace started from the kit inherits
this: an outage of a registry it does not control turns a correct change red, a new CLI
version can change the result without any commit, and every run pays for the download, even
one that only touches documentation.

The templates also miss two rules of this specification: the GitLab `secrets` job uses the
Alpine-based Gitleaks image, although CI images must be glibc-based, and it scans only the
commits of a shallow clone, while the GitHub one scans the whole history.

## What Changes

- **One CI image per marketplace**, defined in `ci/Containerfile` with everything the jobs
  run: Python, git, Node.js, the Claude Code CLI and Gitleaks. Bases by digest; tools by
  exact version and checksum.
- **One build job**, the only one that reaches the Internet for tools. It runs on the default
  branch, when a file of `ci/` changes or by hand, pushes to `{CI_REGISTRY}` with the
  credentials the forge gives the job, and prints the digest.
- **The check jobs** (`validate`, `scripts`, `secrets`) use that image by digest and install
  nothing. What they check does not change, except that `secrets` scans the whole history on
  both forges.
- **A failed build changes nothing:** the jobs keep the digest they pin.
- **Every blocking check says why it blocks:** a comment above the job states the risk it
  prevents, what it depends on and what happens when that dependency is down.
- `scripts/check-marketplace.sh` of the origin fails when a check job of the kit downloads
  something, so the templates cannot regress.

## Parameters

Three new ones, recorded in the parameter table of `bootstrap-skill-marketplace/design.md`
and written as `<placeholders>` in the templates:

- `{CI_RUNNER}`: runner label or tag of the check jobs. The organisation's own runner is
  recommended; a personal instance may use the forge's hosted one.
- `{CI_BUILD_RUNNER}`: runner that can build container images; it may be the same one.
- `{CI_REGISTRY}`: container registry of the CI image; by default, the marketplace
  repository's own registry on `{GIT_HOST}`.

## Design

- **Layout.** `kit/ci/image/` holds `Containerfile`, `bases.sh` and `build.sh`, shared by both forges and
  copied to `ci/` in the new repository. Each forge gets two files: one that builds the image
  and one with the checks.
- **First start.** The digest exists only after the first build, so a new marketplace starts
  in two merges: the first brings `ci/` and the build job; the second, the checks with the
  digest that build printed. Until then, `claude plugin validate` is run by hand, as the
  specification already asks before every commit. *Alternative:* skip the checks while the
  digest is empty; rejected, because a check that skips itself looks green.
- **Bases copied once** to `{CI_REGISTRY}`, keeping their digest, so a rebuild does not depend
  on a public registry either.
- **One exception to glibc.** On GitLab the build job runs in the official Docker client
  image, which is Alpine-based. It only drives the build: nothing of it reaches the CI image,
  and no check runs in it. On GitHub the runner already has Docker.
- **Python minimums.** `python_check.py` refuses an interpreter below its minimum, also in CI.
  Raising the minimums therefore means building the image first and raising its digest in the
  same change as the minimums.
- **Private registry on GitHub.** The jobs read the image with the workflow's own token
  (`packages: read`); only the build has `packages: write`. A pull request from a fork may not
  be able to read a private image: the kit's README says so.
- **Architecture.** The checksums pinned in the kit are for Linux x64, as today; another
  architecture changes them in `ci/Containerfile`.

## What each blocking check prevents and needs

| Job | Risk it prevents | Depends on, when it runs | If that is down |
|-----|------------------|--------------------------|-----------------|
| `validate` | A manifest that breaks installation for every user | The forge | Nothing runs, nothing merges |
| `scripts` | Different copies of the Python check, or broken scripts | The forge | The same |
| `secrets` | A credential published in the history | The forge | The same |

## Verification

- No image is built or tried on a personal computer: only on a runner.
- Without a runner: YAML parses, the check for downloads passes and catches a planted one,
  and the kit's own tests pass.
- With a runner: one disposable repository per forge, started from the kit, whose build and
  checks run for real. An existing GitLab instance already works with this method; the GitHub
  templates have never run anywhere.

## Out of scope

- The CI of the origin repository (`.github/workflows/`), which also installs its tools on
  every run: it is not part of what an instance copies.
- The scanners of `{SCAN_CI_PROJECT}` (`plugin-security`).
- Registering runners or changing project settings.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `marketplace-repository`: three requirements added (CI jobs download nothing when they run;
  CI image built from pinned pieces; blocking checks are justified in writing) and one
  modified (CI images are glibc-based slim images, now by digest, with the build job's client
  as the only exception).
