#!/usr/bin/env bash
# Check that the check jobs of the marketplace kit download nothing when they run and
# take their image by digest. The files that build the image are not checked.
# Usage: scripts/check-kit-ci.sh [file...]   (default: the kit's two check templates)
# Exit codes: 0 = clean, 1 = a download or an image without a digest, 2 = missing file.
set -Eeuo pipefail

CI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/marketplace/kit/ci"
[ "$#" -gt 0 ] || set -- "$CI_DIR/gitlab-ci.yaml" "$CI_DIR/github.yaml"

DOWNLOADS='(^|[^[:alnum:]_-])(npm|npx|pnpm|yarn|pip3?|pipx|uvx?|apt|apt-get|apk|dnf|curl|wget|ansible-galaxy|git clone|docker (pull|run|build))([[:space:]]|$)|uses:[[:space:]]*[^[:space:]]*/(setup-|[^[:space:]]*gitleaks)'
failed=0
for file in "$@"; do
    [ -f "$file" ] || { echo "missing file: $file" >&2; exit 2; }
    # line numbers first, then drop the comments
    code=$(grep -nv '^[[:space:]]*#' "$file")
    if found=$(grep -E "$DOWNLOADS" <<<"$code"); then
        printf '%s downloads tools when it runs:\n%s\n' "$file" "$found" >&2
        failed=1
    fi
    if found=$(grep -E '^[0-9]+:[[:space:]]*(image:[[:space:]]*(#.*)?$|(image|container):[[:space:]]*[^[:space:]&*])' <<<"$code" | grep -v '@sha256:'); then
        printf '%s uses an image without a digest:\n%s\n' "$file" "$found" >&2
        failed=1
    fi
done
exit "$failed"
