# Cleaner Windows 2.0.1 — safety review

## Changes in this source package

1. Added a fail-closed deletion-target policy in `CleanerWindows/Services/CleaningService.cs`.
   - File targets must resolve under the current user's LocalAppData, Roaming AppData, or Temp root.
   - Outside Temp, a known rebuildable cache/log/crash/temp segment must be present.
   - Sensitive path segments (credentials, passwords, cookies, bookmarks, history, sessions, extensions, profile roots, Windows/system folders, WinSxS, Installer, SoftwareDistribution, drivers, Program Files, ProgramData) are rejected.
   - Reparse-point file targets are rejected.
2. Registry keys and values are no longer queued or deleted by the cleaning service.
3. The terminal `clean` command no longer performs deletion; it explains that cleanup must be reviewed in the UI.
4. The bulk Clean action no longer silently analyzes and deletes in one click; a completed Analyze action is required first.
5. Updated package version and safety documentation to 2.0.1.

## Important limitations

- This is a source-level hardening pass, not a security certification.
- No Windows/.NET SDK is available in the packaging environment, so WinUI compilation, NativeAOT publish, and runtime behavior could not be validated here.
- The conservative policy intentionally skips many valid app caches when their path is ambiguous. Do not weaken the policy merely to increase reported reclaimed space.
- The app still relies on the bundled Winapp2 rule catalogue for candidate discovery. Review rule-pack provenance and inspect the preview before every cleanup.
- A clean Windows 10/11 VM regression test is required before production use. Test normal-user and elevated contexts separately; do not run elevated by default.

## Recommended release gate

1. Build `BUILD-ENTERPRISE.bat` on Windows with the documented .NET 10 SDK and NuGet dependencies.
2. Run the app as a standard user on disposable Windows 10 and Windows 11 VMs.
3. Verify Analyze does not mutate files or registry; verify Clean only deletes displayed, eligible files.
4. Verify Windows Update, servicing, Store apps, browser sign-in, bookmarks, passwords, sessions, and user documents remain intact.
5. Verify cancellation, locked files, access-denied paths, reparse points, and missing files fail safely.
6. Publish a signed release only after the above tests pass.
