#!/bin/bash
set -e

cd "$(dirname "$0")/.."

mkdir -p deps

PYTHONPATH="_symbol/jenkins/catapult/" \
    python3 "_symbol/jenkins/catapult/installDepsLocal.py" \
    --target "./deps" \
    --versions "_symbol/jenkins/catapult/versions.properties" \
    --build \
    --download
