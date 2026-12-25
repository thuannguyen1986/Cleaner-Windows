# Cleaner Windows 2.0.3

**An open-source Windows maintenance utility designed around conservative, preview-first cleanup.**

This community fork is based on the source archive identified in the project history. It is not an official upstream product and is not endorsed by the original authors. Copyright notices, the MIT license, and third-party attributions are retained; see [NOTICE.md](NOTICE.md).

## Product scope

The shipped WinUI application exposes the Cleaner workflow only. The Uninstall, Tweaks, Custom, Settings/Options, and Help navigation sections have been removed from the application shell. Legacy module source may remain in the working tree for compatibility review; its publication status is not approved by this package. Apps/Tweaks code must pass the separate security and dependency review before it is exposed or treated as supported functionality.

## Technical profile

| Property | Value |
|---|---|
| Product | Cleaner Windows 2.0.3 |
| Version | 2.0.3 |
| UI | WinUI 3 |
| Runtime | .NET 10 |
| Windows App SDK | 2.0.1 |
| Architectures | x64, ARM64 (project configuration) |
| Default application language | English (United States), en-US |
| License | MIT; see `LICENSE` and third-party notices |

## English-only policy

The application UI and bundled application resources use English (en-US). No language selector or alternate application language packs are shipped. The application does not follow the Windows display language for its UI language.

## Build on Windows

Requirements: Windows 10/11, .NET 10 SDK, approved NuGet feeds, and the Windows App SDK dependencies declared by the project.

1. Extract the complete source ZIP to a working directory.
2. Open PowerShell or Command Prompt in the repository root.
3. Run `BUILD-ENTERPRISE.bat` to restore, build Release, and publish self-contained x64 output.
4. Expected output: `artifacts\publish\win-x64\CleanerWindows.exe`.
5. Validate on a clean Windows virtual machine before any production deployment.

ARM64 build commands:

```powershell
dotnet restore CleanerWindows\CleanerWindows.csproj -p:Platform=ARM64
dotnet build CleanerWindows\CleanerWindows.csproj --configuration Release -p:Platform=ARM64
dotnet publish CleanerWindows\CleanerWindows.csproj --configuration Release -p:Platform=ARM64 -r win-arm64 --self-contained true -o artifacts\publish\win-arm64
```

The source ZIP excludes `bin`, `obj`, build outputs, local settings and secret files. Build release binaries from this exact source revision.

## Safe operation

Version 2.0.3 applies a fail-closed file-target policy: only files under the current user's LocalAppData, Roaming AppData, or temporary directory are considered, and outside the temporary directory a known cache/log/crash/temp segment must be present. Sensitive path segments (including browser credentials, history, sessions, profile roots, Windows system folders, installers, drivers, and Program Files) are excluded. Registry cleanup is disabled everywhere in the Cleaner workflow; registry entries are never queued or modified. Reparse points are rejected throughout the candidate path, including parent directories. Both bulk and single-entry cleanup require a separate completed Analyze step before the Clean action. Automatic `/AUTO` cleanup and new scheduled-clean tasks are disabled; legacy `/AUTO` launches open the normal interactive app and do not clean or shut down Windows. These controls reduce risk but do not constitute a guarantee for every third-party rule or Windows configuration.


- Always scan/analyze and review the proposed targets before cleaning.
- Treat rule packs and INI files as executable policy: review provenance and contents before use.
- Review global exclusions and organization-specific exclusions before deployment.
- Back up important data and pilot with a limited group before broad rollout.
- Do not run elevated unless a documented, approved workflow requires it.
- Do not use registry cleaning as a substitute for supported Windows servicing or application uninstall procedures.

See `ENTERPRISE_READINESS.md` for release gates, `SECURITY-AND-ENTERPRISE-AUDIT.md` for the source audit, and `PLUGIN-REVIEW-STATUS.md` for the unresolved Apps/Tweaks publication gate. These documents describe review work, not a security certification.

## Main source directories

- `CleanerWindows/` — WinUI 3 application and services.
- `CleanerWindows.Core/` — shared parsing, models, and cleanup logic.
- `CleanerWindows.Classic/` — documentation and localization only; Classic application source is not included in this public source package.
- `Winapp2.ini`, `Winappx.ini` — cleanup rule databases; verify provenance and version before use.

## API key storage

Provider API keys are stored separately from `settings.json` in `secrets.dat`, encrypted with Windows DPAPI for the current Windows user. Settings exports do not include API keys; importing a settings backup preserves the keys already stored in the current profile. A DPAPI-protected vault is tied to the Windows user profile and is not portable to another account or machine. Legacy plaintext keys are migrated on load when DPAPI protection succeeds. If the vault cannot be decrypted, the app fails closed rather than reading a stale plaintext fallback.

## Verification status

The source archive can be checked for ZIP integrity and static content. This packaging environment does not provide Windows or the .NET SDK, so it cannot compile WinUI 3, launch the application, or validate runtime behavior. Treat this as a source package requiring Windows build and regression testing, not as a certified production binary.
