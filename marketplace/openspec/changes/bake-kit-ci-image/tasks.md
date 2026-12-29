# Tasks

## 1. Kit: image definition

- [x] 1.1 Write `kit/ci/image/Containerfile` (Python, git, Node.js, Claude Code CLI and Gitleaks, by version and checksum) `kit/ci/image/bases.sh` (bases by digest) and `kit/ci/image/build.sh` (build shared by both forges), with no value of any instance
- [x] 1.2 Check every pinned digest and checksum against its official source

## 2. Kit: templates

- [x] 2.1 GitLab: a file with the build job and one with the checks, on the image by digest, with `<placeholders>` for the runners and the registry, and the whole history in `secrets`
- [x] 2.2 GitHub: the same two files, without `setup-node`, `setup-python`, npm or the Gitleaks download; `packages: write` only in the build
- [x] 2.3 Above each check, the risk it prevents, what it depends on and what happens when that is down

## 3. Recipe

- [x] 3.1 Add `{CI_RUNNER}`, `{CI_BUILD_RUNNER}` and `{CI_REGISTRY}` to the parameter table of the bootstrap design, and to the `AGENTS.md` of the skeleton with the rule and how to raise a version
- [x] 3.2 Update task 10.2 of the bootstrap: two merges, digest and runners
- [x] 3.3 Update `kit/README.md` and `marketplace/README.md`: files, first start in two merges, forks and private images

## 4. Verification

- [x] 4.1 In `scripts/check-marketplace.sh`, fail when a check job of the kit installs or downloads something or uses an image without a digest; test it with a planted download
- [ ] 4.2 Run the templates in one disposable repository per forge, on a runner, never on a personal computer: first build, checks, a failed build that blocks nothing, and a documentation-only change
- [ ] 4.3 Fold the requirements into the bootstrap delta and the main `marketplace-repository` spec, and archive this change in the same commit
