#!/bin/bash
set -e

cd "$(dirname "$0")/.."


rm -rf symbol-deb/usr/local/catapult
mkdir -p symbol-deb/usr/local/catapult/bin
mkdir -p symbol-deb/usr/local/catapult/lib
mkdir -p symbol-deb/usr/local/catapult/deps


cp build/bin/catapult* symbol-deb/usr/local/catapult/bin

cp build/bin/libcatapult* symbol-deb/usr/local/catapult/lib

cp -r deps/boost/lib/*.so* symbol-deb/usr/local/catapult/deps
cp -r deps/facebook/lib/*.so* symbol-deb/usr/local/catapult/deps
cp -r deps/mongodb/lib/*.so* symbol-deb/usr/local/catapult/deps
cp -r deps/openssl/*.so* symbol-deb/usr/local/catapult/deps
cp -r deps/openssl/engines-3 symbol-deb/usr/local/catapult/deps
cp -r deps/openssl/ossl-modules symbol-deb/usr/local/catapult/deps
cp -r deps/zeromq/lib/*.so* symbol-deb/usr/local/catapult/deps


for f in "symbol-deb/usr/local/catapult/bin/"*; do
  if [ -f "$f" ] && [ ! -L "$f" ]; then
    if file "$f" | grep -q "ELF"; then
      patchelf --set-rpath '$ORIGIN/../deps:$ORIGIN/../lib' "$f"
    fi
  fi
done
for f in "symbol-deb/usr/local/catapult/lib/"*; do
  if [ -f "$f" ] && [ ! -L "$f" ]; then
    if file "$f" | grep -q "ELF"; then
      patchelf --set-rpath '$ORIGIN/../deps' "$f"
    fi
  fi
done
for f in "symbol-deb/usr/local/catapult/deps/"*.so*; do
  if [ -f "$f" ] && [ ! -L "$f" ]; then
    if file "$f" | grep -q "ELF"; then
      patchelf --set-rpath '$ORIGIN' "$f"
    fi
  fi
done

# ldd で not found があれば表示する
for f in "symbol-deb/usr/local/catapult/bin/"*; do
  if [ -f "$f" ] && [ ! -L "$f" ]; then
    if file "$f" | grep -q "dynamically linked"; then
      echo "ldd $f | grep 'not found'"
      ldd "$f" | grep 'not found' || true
    fi
  fi
done
for f in "symbol-deb/usr/local/catapult/lib/"*; do
  if [ -f "$f" ] && [ ! -L "$f" ]; then
    if file "$f" | grep -q "shared object"; then
      echo "ldd $f | grep 'not found'"
      ldd "$f" | grep 'not found' || true
    fi
  fi
done
for f in "symbol-deb/usr/local/catapult/deps/"*.so*; do
  if [ -f "$f" ] && [ ! -L "$f" ]; then
    if file "$f" | grep -q "shared object"; then
      echo "ldd $f | grep 'not found'"
      ldd "$f" | grep 'not found' || true
    fi
  fi
done
