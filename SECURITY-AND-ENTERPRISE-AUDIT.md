# Cleaner Windows 2.0.3 — security and enterprise audit notes

## Scope and limitations

This is a source-level safety review, not a security certification, penetration test, Windows integration test, or guarantee that every third-party cleanup rule is harmless. Build and test the package on supported Windows 10/11 virtual machines before production use.

## Safety controls in this revision

- File cleanup is restricted to the current user's LocalAppData, Roaming AppData, and temporary directory. Known sensitive path segments are rejected.
- Reparse points are rejected along the complete path from a candidate file to its trusted root, including parent junctions and symbolic links.
- Candidate analysis is read-only. The user must run Analyze and review the result before bulk or single-entry Clean.
- Registry cleanup is disabled: Registry rules are parsed for compatibility but no Registry keys or values are queued or modified by the Cleaner workflow.
- Legacy `/AUTO` and `/SHUTDOWN` command-line flags do not run background cleanup or shut down Windows. New scheduled-clean tasks cannot be created; the Settings page supports removing a legacy task.
- CLI `clean` remains non-destructive.
- The app manifest remains `asInvoker`; do not run elevated by default.

- Provider API keys are excluded from `settings.json` and settings exports. They are stored in a separate DPAPI CurrentUser-protected `secrets.dat`; legacy plaintext values are migrated when protection succeeds. The vault is bound to the current Windows user profile and is not a cross-device portable secret store.

## Remaining risks and operational guidance

- A cleanup rule pack is policy that selects deletion targets. Use trusted, versioned rule databases and inspect the exact preview before cleaning.
- A time-of-check/time-of-use race remains possible between preview and deletion. The app revalidates the path and reparse-point chain immediately before deletion, but a hostile process with concurrent filesystem access could still race the operation.
- The temporary directory is treated as a cleanup-eligible area; review the preview and retain exclusions for any application-specific temporary data.
- User-configured post-clean commands are powerful shell commands. Leave this feature disabled unless the commands are understood and deliberately configured.
- Apps/Tweaks modules contain package removal, shell invocation, and Registry mutation code. They remain under review and are not approved as supported or enterprise-ready features.
- DPAPI migration, key entry, export/import, portable-folder permissions, and NativeAOT behavior still require Windows regression tests. This source-only remediation has not been compiled in this packaging environment.
- No Windows/.NET SDK is available in this packaging environment, so WinUI compilation, NativeAOT publish, and runtime behavior are not certified here.

## Required release gate

1. Run `tools\verify-source.ps1` on Windows PowerShell.
2. Run `BUILD-ENTERPRISE.bat` using the documented .NET 10 SDK and approved NuGet sources.
3. Test on disposable Windows 10 and Windows 11 VMs as a standard user.
4. Exercise reparse-point, locked-file, cancellation, exclusions, stale scan, registry, CLI, and legacy scheduled-task cases.
5. Run malware scanning, dependency review, code signing, checksum verification, and a limited pilot before broad deployment.
