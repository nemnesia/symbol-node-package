#!/bin/bash
set -e

cd "$(dirname "$0")/.."

rm -rf build
mkdir -p build
cd build

BOOST_ROOT="$(realpath ../deps/boost)" \
    cmake ../_symbol/client/catapult \
        -DENABLE_TESTS=OFF \
        -DCMAKE_BUILD_TYPE=RelWithDebInfo \
        -DCMAKE_PREFIX_PATH="$(realpath ../deps/mongodb);$(realpath ../deps/facebook);$(realpath ../deps/google);$(realpath ../deps/zeromq);$(realpath ../deps/openssl)" \
        -GNinja

ninja publish

ninja
