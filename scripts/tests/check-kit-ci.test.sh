#!/usr/bin/env bash
# Tests of scripts/check-kit-ci.sh. Usage: scripts/tests/check-kit-ci.test.sh
set -Eeuo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
CHECK="$ROOT/scripts/check-kit-ci.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
failures=0

# expect <exit code> <name> <file content> [file name]
expect() {
    local file="$tmp/${4:-ci.yaml}"
    printf '%s\n' "$3" >"$file"
    code=0
    bash "$CHECK" "$file" >/dev/null 2>&1 || code=$?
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

sha=3d3c42e5aac5ba805825da76410c181273ba90b1
expect 0 "action by commit" $'steps:\n  - uses: actions/checkout@'"$sha"' # v7.0.1'
expect 0 "quoted action by commit" $'steps:\n  - name: x\n    uses: "actions/checkout@'"$sha"'"'
expect 0 "local action" $'steps:\n  - uses: ./.github/actions/local'
expect 0 "container action by digest" $'steps:\n  - uses: docker://r/tool@sha256:0'
expect 1 "action by tag" $'steps:\n  - uses: actions/checkout@v7'
expect 1 "action by tag under a name" $'steps:\n  - name: x\n    uses: actions/checkout@v7.0.1'
expect 1 "action by branch" $'steps:\n  - uses: actions/checkout@main'
expect 1 "action by short hash" $'steps:\n  - uses: actions/checkout@3d3c42e'
expect 1 "action by tag, hash in the comment" $'steps:\n  - uses: actions/checkout@v7 # x@'"$sha"
expect 1 "action in flow form by tag" $'steps:\n  - {uses: actions/checkout@v7}'
expect 1 "container action by tag" $'steps:\n  - uses: docker://r/tool:v1'
expect 0 "the image workflow may download" $'steps:\n  - run: docker build ci' github-image.yaml
expect 1 "the image workflow pins its actions" $'steps:\n  - uses: actions/checkout@v7' github-image.yaml
exit "$failures"
