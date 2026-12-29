#!/usr/bin/env bash
# Tests of scripts/check-kit-ci.sh. Usage: scripts/tests/check-kit-ci.test.sh
set -Eeuo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
CHECK="$ROOT/scripts/check-kit-ci.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
failures=0

# expect <exit code> <name> <file content>
expect() {
    printf '%s\n' "$3" >"$tmp/ci.yaml"
    code=0
    bash "$CHECK" "$tmp/ci.yaml" >/dev/null 2>&1 || code=$?
    if [ "$code" -eq "$1" ]; then echo "ok   $2"; else echo "FAIL $2: exit $code, expected $1"; failures=1; fi
}

expect 0 "image by digest, no download" $'job:\n  image: "r/ci@sha256:<digest>"\n  script:\n    - claude plugin validate .'
expect 0 "a comment may name npm" $'# npm install is not used\njob:\n  image: r/ci@sha256:0'
expect 1 "npm install" $'job:\n  script:\n    - npm install --global tool'
expect 1 "curl" $'steps:\n  - run: curl -fsSL https://example.com/tool'
expect 1 "apt-get after &&" $'script:\n  - true && apt-get install -y git'
expect 1 "setup action" $'steps:\n  - uses: actions/setup-node@v7'
expect 1 "image by tag" $'job:\n  image: python:3.15-slim'
expect 1 "image name by tag" $'job:\n  container:\n    image: node:26'
expect 1 "image in block form" $'job:\n  image:\n    name: tool:v1'
exit "$failures"
