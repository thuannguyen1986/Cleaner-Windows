# Release notes — Cleaner Windows 2.0.2

## Safety changes

- Registry cleanup is disabled in the Cleaner engine. Registry rules are not queued and no Registry keys or values are deleted.
- Reject reparse points across every path component from a candidate file to the trusted user-data root, including parent junctions and symbolic links.
- Single-entry cleanup now requires a separate Analyze result; it no longer scans and deletes in one action.
- Legacy `/AUTO` and `/SHUTDOWN` flags no longer trigger unattended cleanup or system shutdown.
- Creation of scheduled-clean tasks is disabled. The Settings page can remove an existing legacy task.
- Source verification checks now enforce the least-privilege manifest, Registry non-mutation, reparse-point guard, and prior-Analyze gate.

## What is not claimed

This is a source ZIP, not a compiled or certified Windows release. The package has been structurally checked in this environment, but WinUI/.NET 10 compilation, NativeAOT publishing, Windows runtime behavior, and integration tests must be completed on Windows 10/11 before production use.
