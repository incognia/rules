#!/bin/sh
# Build the CI image and push it to your registry. Run only by the build job, never on a
# personal computer; the job has already logged in to the registry.
# Usage: IMAGE_REPO=<registry path> REVISION=<commit> SOURCE_URL=<repository URL> sh ci/build.sh
# Prints the reference, with its digest, that the check jobs must use.
# Exit codes: 0 = built and pushed; other = the step that failed.
set -eu

: "${IMAGE_REPO:?registry path of this repository}" "${REVISION:?commit}" "${SOURCE_URL:?repository URL}"
here=$(dirname "$0")
# shellcheck source=/dev/null
. "$here/bases.sh"

# Run a push up to three times: a registry may deny the first push of a new package
# (GitHub's does, now and then). A real lack of permission still fails after the third.
retry() {
    attempt=1
    until "$@"; do
        [ "$attempt" -lt 3 ] || return 1
        attempt=$((attempt + 1))
        echo "Push failed; attempt $attempt of 3" >&2
        sleep 5
    done
}

# Copy a base to your registry, keeping its digest, unless it is already there.
mirror() {
    name=$1 source=$2
    digest=${source##*@} tagged=${source%@*}
    copy="$IMAGE_REPO/base/$name"
    if docker buildx imagetools inspect "$copy@$digest" >/dev/null 2>&1; then
        echo "Base $name: already in the registry ($digest)"
    else
        echo "Base $name: copied from $tagged"
        retry docker buildx imagetools create --tag "$copy:${tagged##*:}" "$source"
        docker buildx imagetools inspect "$copy@$digest" >/dev/null
    fi
}
mirror python "$PYTHON_IMAGE"
mirror node "$NODE_IMAGE"

image="$IMAGE_REPO/ci:$REVISION"
docker build \
    --build-arg "PYTHON_IMAGE=$IMAGE_REPO/base/python@${PYTHON_IMAGE##*@}" \
    --build-arg "NODE_IMAGE=$IMAGE_REPO/base/node@${NODE_IMAGE##*@}" \
    --label "org.opencontainers.image.revision=$REVISION" \
    --label "org.opencontainers.image.source=$SOURCE_URL" \
    -f "$here/Containerfile" -t "$image" "$here"
retry docker push "$image"
echo "Use this reference in the check jobs:"
docker image inspect --format '{{index .RepoDigests 0}}' "$image"
