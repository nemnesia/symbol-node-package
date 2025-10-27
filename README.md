# Symbol Node Package

A project for building Symbol Catapult server and creating distributable packages.

## Overview

This project provides a build environment for building Symbol Catapult server and its dependencies, and distributing them as Debian packages.

## Project Structure

```
symbol-node-package/
├── _symbol/              # Symbol repository (submodule)
├── deps/                 # Built dependencies
├── build/                # Build output directory
├── scripts/              # Build scripts
├── symbol-deb/           # Package structure
└── symbol-catapult.deb   # Generated Debian package
```

## Prerequisites

- Ubuntu/Debian Linux environment
- CMake 3.28 or higher
- Ninja Build System
- C++17 compiler
- patchelf
- Required development tools

## Build Instructions

### 1. Clone the Repository

```bash
git clone --recursive https://github.com/nemnesia/symbol-node-package.git
cd symbol-node-package
```

### 2. Install Dependencies

```bash
./scripts/installDepsLocal.sh
```

This script locally builds the following dependencies:

- Boost
- OpenSSL
- MongoDB C++ driver
- ZeroMQ
- RocksDB
- Google Test/Benchmark

### 3. Build Catapult

```bash
./scripts/buildCatapult.sh
```

### 4. Create Package

```bash
./scripts/moveCatapult.sh    # Place files and set RPATH
./scripts/makePackage.sh     # Create Debian package
```

## Script Details

### `installDepsLocal.sh`

- Builds and installs all dependencies in the `deps/` directory
- Manages versions and configurations for each dependency

### `buildCatapult.sh`

- Builds Symbol Catapult server
- Links dependencies with appropriate CMake configuration
- Fast build using Ninja

### `moveCatapult.sh`

- Places build artifacts
- Sets RPATH for shared libraries
- Verifies dependency resolution

### `makePackage.sh`

- Creates Debian package
- Sets metadata and control files

## Artifacts

### Binary Files

- `catapult.server` - Main server
- `catapult.broker` - Broker service
- `catapult.recovery` - Recovery tool
- Other tool suite

### Installation Location

```
/usr/local/catapult/
├── bin/          # Executable files
├── lib/          # Catapult libraries
└── deps/         # Dependency libraries
```

## Usage

### Package Installation

```bash
sudo dpkg -i symbol-catapult.deb
```

### Server Startup

```bash
/usr/local/catapult/bin/catapult.server
```

### Address Generation Example

```bash
/usr/local/catapult/bin/catapult.tools.addressgen -h
```

## Troubleshooting

### Dependency Verification

```bash
# Check dependency resolution status
ldd /usr/local/catapult/bin/catapult.server

# Check RPATH
patchelf --print-rpath /usr/local/catapult/bin/catapult.server
```

### Log Verification

```bash
# Check server logs
tail -f /var/log/catapult/catapult.log
```

## Developer Information

### Symbol Version

- Branch: `client/catapult/v1.0.3.9`
- Commit: Latest stable version

### Build Configuration

- Release build (RelWithDebInfo)
- Tests disabled
- Optimized performance settings

## License

This project follows the Symbol platform license.

## Contributing

1. Fork this repository
2. Create a feature branch
3. Commit your changes
4. Submit a pull request

## Support

- Issue tracker: GitHub Issues
- Documentation: [Symbol Developer Documentation](https://docs.symbol.dev/)
- Community: [Symbol Discord](https://discord.gg/symbol)
