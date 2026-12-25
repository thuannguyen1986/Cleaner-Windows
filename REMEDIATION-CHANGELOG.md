# Remediation candidate changelog

Prepared: 2026-12-25
Base: uploaded `CleanerWindows-Audit-Source.zip`
Product version retained: 2.0.3 (not a signed release)

## Changes in this candidate

- Removed all `bin`, `obj`, `.vs`, `artifacts`, package-cache and test-output folders from the source package.
- Removed local settings, secret files, signing material and Classic files outside the approved documentation/localization scope.
- Added a DPAPI CurrentUser vault for provider API keys; API key properties are excluded from settings JSON and exports.
- Added migration logic for legacy plaintext API key values, with fail-closed behavior if the protected vault cannot be read.
- Preserved current profile API keys when importing a settings backup.
- Corrected the website repository/release/issues links and removed the Classic download claim.
- Added the actual WinUI version metadata file and rewrote the release helper for this repository's single published WinUI project.
- Updated version/audit/enterprise documentation and added the Apps/Tweaks review status.
- Expanded the source verification script with Classic-scope and secret-file checks.

## Not yet cleared for public release

- Apps/Tweaks source remains in this audit candidate because it needs review in project context. It is not approved for enterprise use or public feature claims.
- DPAPI migration, export/import, portable-folder behavior, and NativeAOT compatibility require Windows testing.
- The packaging environment has no .NET SDK, Windows SDK, or PowerShell 5.1; no Windows build, test run, runtime validation, signing, malware scan, dependency/license audit, or VM test is claimed.
- Product version remains 2.0.3. Create a separately reviewed release/version bump only after Windows validation.
