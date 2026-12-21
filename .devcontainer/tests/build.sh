#!/usr/bin/env bash
set -euo pipefail

docker build --file "${1:-.devcontainer/Dockerfile}" --tag tutorials-devcontainer-test .
docker run --rm tutorials-devcontainer-test python -c 'import numpy, scipy, torch'
