# Changelog

All notable changes to Qt DynamicDashboard are documented in this file.

This project follows a versioned release scheme. The version in the root
`CMakeLists.txt` is the canonical project/package version.

## [1.0.0] - Unreleased

### Added

- Reusable Qt Quick/QML dashboard module with the `Dashboard` import URI.
- Dashboard views, builder, widgets, chart components, reusable UI components,
  and dashboard pages.
- C++ data source and data model integration.
- JSON and CSV data-loading support.
- REST API data retrieval support.
- Chart model and report-generation components.
- Three example applications: BasicApp, JsonApp, and RestApiApp.
- CMake installation and exported target support for `Dashboard::DashboardPlugin`.
- Qt Quick Test coverage and a GitHub Actions CI workflow, including an
  installed-package consumer build.

### Fixed

- Restore the QML Quick Test suite and fail configuration if no QML tests exist.
- Set the build-tree QML import path reliably, including when an old CMake cache
  contains an empty value.
- Declare the Qt Quick QML imports used by the module and remove internal
  self-imports.
- Keep report configuration properties writable through the QML page API.
- Handle UTF-8 BOM-prefixed CSV headers and degenerate line/donut chart inputs.
- Exclude local build output, IDE settings, and temporary editor files from Git.

### Compatibility

- Core library: Qt 6.8 or newer.
- Example applications and the current CI configuration: Qt 6.10 or newer.
- CMake 3.21 or newer.
- C++17.

### Notes

- This entry is a release-preparation draft. Replace `Unreleased` with the
  actual publication date when the `v1.0.0` GitHub release is published.
- Platform support beyond the Linux/GCC configuration must not be claimed
  until it has been tested in CI.
