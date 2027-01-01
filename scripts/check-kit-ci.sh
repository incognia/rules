#!/usr/bin/env bash
# Check that the check jobs of the marketplace kit download nothing when they run and
# take their image by digest, and that every GitHub action is pinned by commit. A file named
# *-image.yaml builds the image, so it may download; its actions are checked all the same.
# Usage: scripts/check-kit-ci.sh [file...]   (default: the two check templates and github-image.yaml)
# Exit codes: 0 = clean, 1 = a download, an image without a digest or an action not pinned,
# 2 = missing file.
set -Eeuo pipefail

CI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/marketplace/kit/ci"
[ "$#" -gt 0 ] || set -- "$CI_DIR/gitlab-ci.yaml" "$CI_DIR/github.yaml" "$CI_DIR/github-image.yaml"

DOWNLOADS='(^|[^[:alnum:]_-])(npm|npx|pnpm|yarn|pip3?|pipx|uvx?|apt|apt-get|apk|dnf|curl|wget|ansible-galaxy|git clone|docker (pull|run|build))([[:space:]]|$)|uses:[[:space:]]*[^[:space:]]*/(setup-|[^[:space:]]*gitleaks)'
# every "uses:" key, and the values it may have: local, container by digest, full commit hash
USES='^[0-9]+:([[:space:]]*-)?[[:space:]]*([{].*)?["'\'']?uses["'\'']?[[:space:]]*:'
PINNED="${USES}[[:space:]]*[\"']?(\./[^[:space:]]*|docker://[^[:space:]]+@sha256:[^[:space:]]+|[^[:space:]@]+@[0-9a-f]{40})[\"']?[[:space:]]*([},#].*)?\$"
failed=0
for file in "$@"; do
    [ -f "$file" ] || { echo "missing file: $file" >&2; exit 2; }
    # line numbers first, then drop the comments
    code=$(grep -nv '^[[:space:]]*#' "$file")
    if [[ "$file" != *-image.yaml ]] && found=$(grep -E "$DOWNLOADS" <<<"$code"); then
        printf '%s downloads tools when it runs:\n%s\n' "$file" "$found" >&2
        failed=1
    fi
    if found=$(grep -E '^[0-9]+:[[:space:]]*(image:[[:space:]]*(#.*)?$|(image|container):[[:space:]]*[^[:space:]&*])' <<<"$code" | grep -v '@sha256:'); then
        printf '%s uses an image without a digest:\n%s\n' "$file" "$found" >&2
        failed=1
    fi
    if found=$(grep -E "$USES" <<<"$code" | grep -vE "$PINNED"); then
        printf '%s uses an action that is not pinned by commit:\n%s\n' "$file" "$found" >&2
        failed=1
    fi
done
exit "$failed"
