#!/bin/bash
set -e

cd "$(dirname "$0")/.."


rm -rf symbol-deb/usr/local/catapult
mkdir -p symbol-deb/usr/local/catapult/bin
mkdir -p symbol-deb/usr/local/catapult/lib
mkdir -p symbol-deb/usr/local/catapult/deps


cp build/bin/catapult* symbol-deb/usr/local/catapult/bin

cp build/lib/libcatapult* symbol-deb/usr/local/catapult/lib

cp -r deps/boost/lib/*.so* symbol-deb/usr/local/catapult/deps
cp -r deps/facebook/lib/*.so* symbol-deb/usr/local/catapult/deps
cp -r deps/mongodb/lib/*.so* symbol-deb/usr/local/catapult/deps
cp -r deps/openssl/*.so* symbol-deb/usr/local/catapult/deps
cp -r deps/openssl/engines-3 symbol-deb/usr/local/catapult/deps
cp -r deps/openssl/ossl-modules symbol-deb/usr/local/catapult/deps
cp -r deps/zeromq/lib/*.so* symbol-deb/usr/local/catapult/deps
