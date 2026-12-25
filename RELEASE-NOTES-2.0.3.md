# Release notes — Cleaner Windows 2.0.3

## Release scope

This source archive corrects release identity metadata after Windows runtime validation
reported that the package label was 2.0.3 while the executable still identified itself
as Cleaner Windows 2.0.2.

## Changes

- Set AssemblyVersion and FileVersion to 2.0.3.0.
- Set Version and AssemblyInformationalVersion to 2.0.3.
- Set Windows file Product metadata and AppInfo product label to Cleaner Windows 2.0.3.
- Synchronize version.txt and the README release label.

## Validation status

This is a source metadata correction. It is not a new Windows binary and has not been
compiled or runtime-tested in this packaging environment. Run BUILD.bat or
BUILD-ENTERPRISE.bat on Windows, then verify FileVersion, ProductVersion and ProductName
on the newly built executable. Re-run safety and regression tests before deployment.
