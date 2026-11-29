# Contributing to Qt DynamicDashboard

Thank you for your interest in contributing to Qt DynamicDashboard.

## Before you start

- Check the existing issues and pull requests to avoid duplicated work.
- For significant changes, open an issue first to discuss the proposed direction.
- Keep changes focused and maintain compatibility with the project's supported Qt versions.

## Development requirements

- Qt 6.8 or newer for the library.
- Qt 6.10 or newer to build all example applications.
- CMake 3.21 or newer.
- A C++17-compatible compiler.
- The Qt modules listed in the root `CMakeLists.txt`.

## Build

Configure and build the project from its root directory:

```bash
cmake -S . -B build \
  -DCMAKE_PREFIX_PATH="/path/to/Qt/6.10.1/gcc_64" \
  -DBUILD_EXAMPLES=ON \
  -DBUILD_TESTING=ON
cmake --build build --parallel
ctest --test-dir build --output-on-failure
```

Adjust the Qt path and version for your environment. Building all examples currently requires Qt 6.10 or newer.

## Code and QML guidelines

- Follow the existing C++ and QML style in the surrounding files.
- Prefer small, focused changes with clear names and responsibilities.
- Keep public API changes documented and explain compatibility implications.
- Avoid adding dependencies unless they are necessary and justified.
- Do not commit generated build directories, local IDE settings, or credentials.

## Pull requests

A pull request should:

1. Explain the problem and the proposed solution.
2. Reference related issues, where applicable.
3. Include or update tests for behavior changes.
4. Update documentation and examples when public behavior or APIs change.
5. Report the Qt version, compiler, and platform used for validation.
6. Pass the available CI checks, or clearly explain any checks that could not be run.

Keep each pull request focused. Maintainers may request changes before merging.

## Reporting bugs

Use the GitHub issue tracker for reproducible bugs and include steps to reproduce, expected behavior, actual behavior, and relevant build or runtime details. Do not publish security vulnerabilities in public issues; follow [SECURITY.md](SECURITY.md) instead.
