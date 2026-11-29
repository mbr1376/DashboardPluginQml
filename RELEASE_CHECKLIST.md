# Release checklist

Use this checklist before publishing a GitHub release.

## Before tagging

- [ ] Review the full diff and confirm that no temporary or local files are included.
- [ ] Confirm the version in the root `CMakeLists.txt` matches the intended release tag.
- [ ] Update `CHANGELOG.md` with the release date and final user-visible changes.
- [ ] Confirm the MIT license and copyright information are correct.
- [ ] Run the documented configure and build commands with the supported Qt SDK.
- [ ] Run `ctest --test-dir build --output-on-failure` and confirm all tests pass.
- [ ] Run all three example applications manually.
- [ ] Install the library and build `tests/consumer` against the installed package.
- [ ] Confirm the GitHub Actions CI workflow is green on the commit to be released.
- [ ] Review README requirements and supported-platform statements.

## Publish

1. Merge the reviewed changes into `main`.
2. Create an annotated tag matching the CMake project version, for example:

   ```bash
   git tag -a v1.0.0 -m "Qt DynamicDashboard 1.0.0"
   git push origin v1.0.0
   ```

3. Create a GitHub Release from that tag.
4. Copy the corresponding `CHANGELOG.md` entry into the release description.
5. Attach source archives or binary packages only after they have been built and verified.

## After publishing

- [ ] Confirm the release page and source archive are available.
- [ ] Verify the release tag points to the intended commit.
- [ ] Announce the release with its Qt/CMake requirements and known limitations.
