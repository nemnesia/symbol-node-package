#!/bin/bash
set -e

cd "$(dirname "$0")/.."

rm -rf symbol-catapult.deb

dpkg-deb --build symbol-deb symbol-catapult.deb
