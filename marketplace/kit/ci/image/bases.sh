# Bases of the CI image, by version and digest. build.sh copies them once to your registry,
# keeping the digest, and builds from the copies. To raise one, change its line here: the
# build job runs when a file of ci/ changes.
# The Python must meet the minimums of scripts/python_check.py.
# shellcheck shell=sh disable=SC2034
PYTHON_IMAGE=docker.io/library/python:3.15.3-slim-trixie@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a
NODE_IMAGE=docker.io/library/node:26.15.1-trixie-slim@sha256:a74d637856659a6f5bb7e8e815a0c9c0be1901711ae0d0279c1e8a53e8d0c27e
