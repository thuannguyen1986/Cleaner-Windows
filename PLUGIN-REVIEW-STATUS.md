# Apps/Tweaks module review status

**Status: REVIEW REQUIRED — not approved for enterprise use or public feature claims.**

The source archive contains legacy modules under `CleanerWindows/Plugins/Apps` and
`CleanerWindows/Plugins/Tweaks`. They are retained in this audit copy so the application
source can be reviewed in context; their presence is not an approval to enable or deploy them.

## Findings requiring remediation and tests

- `Apps/PackageService.cs` includes AppX package removal operations. Review package identity
  validation, user confirmation, rollback limitations, and per-user versus provisioned
  package behavior.
- `Apps/ProgramService.cs` launches uninstall commands through `cmd.exe /c`. Treat registry
  uninstall strings as untrusted input; replace shell parsing with safe process invocation
  and validate executable paths and arguments.
- `Tweaks/RegistryService.cs` and `Tweaks/Applier.cs` write/delete Registry values and keys.
  Require explicit allowlisted paths, value-type validation, backups, restore support, and
  per-tweak risk classification.
- Review all `.ini` rule databases for provenance, license, command execution, and destructive
  behavior. Do not assume a text rule is harmless because it is not compiled code.
- The modules are not exposed in the current Cleaner navigation, but they are still source
  files in the project tree. UI hiding alone is not a security boundary.

## Publication gate

Do not advertise Apps/Tweaks as supported features or enable them in a production build until
the code review, dependency/license review, static analysis, and Windows integration tests
have passed. This audit package does not claim those gates have passed.
