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
- [x] 4.2 Run the GitHub templates in a disposable repository, on a hosted runner, never on a personal computer: the image build, the checks passing on a good pull request and each check failing on a planted fault
- [ ] 4.3 Not done, by decision of the repository owner on 29 December 2026: run the GitLab templates in a disposable project. They have never run; neither forge has been tried with a documentation-only change or with a failed rebuild while the checks already pin a digest. The kit's README says that GitLab is untested
- [x] 4.4 Fold the requirements into the bootstrap delta and the main `marketplace-repository` spec, and archive this change in the same commit
