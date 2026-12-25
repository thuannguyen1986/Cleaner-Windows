# Enterprise readiness and operational policy

## Release intent

Cleaner Windows 2.0.3 is an enterprise-oriented engineering fork, not a claim of enterprise certification. A release must not be promoted to production fleet-wide until it has passed the organization's own pilot, security, compatibility, and recovery gates.

## Safety model

1. Run the application as the signed-in user. The application manifest requests `asInvoker`; do not run the cleaner elevated by default.
2. Analyze first. Review the complete candidate list and estimated impact before invoking cleanup.
3. Treat Winapp2 and custom INI files as executable policy in the sense that they determine deletion targets. Accept rule packs only from reviewed, versioned, trusted sources.
4. Keep global exclusions enabled where required by organizational policy. Validate exclusions against the exact resolved paths on pilot machines.
5. Back up important user data and test cleanup rules against representative non-production profiles before deployment.
6. Do not use broad registry or filesystem cleanup as a substitute for supported Windows servicing or application uninstall procedures.

## Build and release gates

- Build on Windows with the .NET 10 SDK and the Windows App SDK dependencies declared in the project.
- Restore dependencies from approved package sources; review dependency updates and lock down package sources in controlled build environments.
- Build both x64 and ARM64 configurations. Publish and launch-test on each supported architecture.
- Verify startup, first-run settings, scan-only operation, cancellation, cleanup, exclusions, locked-file behavior, registry non-mutation, legacy scheduled-task behavior, CLI analyze-only behavior, and crash logging.
- Test with standard-user accounts and least-privilege policies. Confirm no unexpected elevation prompts.
- Run static analysis, dependency vulnerability review, malware scanning, and software-composition/license review before signing.
- Sign release executables and installers with the organization's code-signing certificate. Publish SHA-256 checksums and a software bill of materials.
- Roll out to a small pilot ring first; retain rollback instructions and a known-good prior release.

## Safety-specific release checks

- Verify a symlink/junction in any parent directory of a cache candidate is rejected, not merely a reparse-point final file.
- Verify single-entry Clean refuses to run until a separate Analyze result exists.
- Verify `/AUTO` and `/SHUTDOWN` never perform cleanup or power off the machine.
- Verify Task Scheduler creation is disabled and an existing legacy task can be removed.
- Verify no Cleaner code path queues or mutates Registry keys or values.

## Security and publication boundaries

- API keys are protected with Windows DPAPI for the current user and excluded from settings exports. Validate legacy-key migration and recovery on supported Windows versions before release.
- Apps/Tweaks modules are still under security and dependency review. They are not approved for enterprise deployment or represented as supported functionality until that review is complete.
- The Classic directory in this package is documentation/localization-only; no Classic application source is included.

## Known validation limitation of this source package

The package was inspected and its ZIP integrity was checked, but a Windows build and runtime test were not possible in the packaging environment. No claim is made that a compiled Cleaner Windows 2.0 executable has passed Windows integration testing. Use `BUILD-ENTERPRISE.bat` on Windows to perform the build and publish steps, then complete the gates above.

## Support boundaries

This community fork is provided under the retained license and without an enterprise support SLA, warranty, compliance certification, or guaranteed compatibility with every third-party application. Organizations requiring those assurances must establish their own support and validation process.
