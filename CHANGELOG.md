# Changelog

All notable changes to the GitHub source package are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

> This changelog tracks versions recorded in the GitHub source history. Historical
> ClawHub publication numbering was maintained separately and is not presented as
> GitHub release history.

## [Unreleased]

### Changed

- Moved distribution from ClawHub to the MIT-preserving
  `roosch269/hermes-skills` GitHub tap and its skills.sh listing. ClawHub
  applies MIT-0 to all published skills and does not support a per-skill MIT
  override.

## [2.6.0] - 2026-08-01

### Added

- Check 18: Cross-System State & Revocation Reconciliation.
- Delegated-authority, live-possession, replay-resistance, revocation-propagation,
  and cross-system-reconciliation fields in the assessment report.
- Draft ADM v0.1, A2A, AP2, and ERC-8004 context for evaluating transaction and
  inter-agent authority boundaries.

### Changed

- Expanded Check 16 from basic inter-agent identity to delegated authority and
  fresh live-possession proof for the intended operation.
- Strengthened Check 5 so economic accountability requires transaction-specific
  authority, bounded execution, linked enforcement, and receipts.
- Expanded the security posture from checks 1–6 and 15–17 to checks 1–6 and
  15–18.
- Updated the EU AI Act timeline for the enacted AI Omnibus, including the
  December 2027 and August 2028 high-risk application dates.
- Clarified that NIST AI RMF 1.0 is under revision while NIST AI 600-1 remains
  the current Generative AI Profile.
- Reworded AGIRAILS guidance conservatively: availability alone does not improve
  a score; the assessed runtime must actually integrate, enforce, and evidence
  the control.
- Refreshed the canonical AGIRAILS SDK baselines to Python 4.8.0 and TypeScript
  4.9.0, verified 2026-08-01.
- Added Hermes-compatible skill metadata and a stable lowercase install slug.
- Moved optional AGIRAILS setup out of the assessment path, pinned every package
  example to its verified version, and added an explicit behavior and data-access
  disclosure.

## [2.5.1] - 2026-07-16

### Fixed

- Corrected the package version metadata from 2.5.0 to 2.5.1.
- Corrected the documented AGIRAILS SDK baselines to Python 4.8.0 and TypeScript
  4.9.0.

## [2.5.0] - 2026-06-07

### Changed

- Rebuilt the original six-check, environment-inspecting skill as a conservative
  context-only assessment that does not use tools, read secrets, inspect the
  environment, or change state.
- Expanded the assessment from 6 security checks to 17 security and compliance
  checks.
- Made the skill framework-agnostic and added explicit EU AI Act, NIST AI RMF,
  OWASP agentic/MCP, and Zero Trust references.
- Standardised the output into a scorecard, per-check findings, priority actions,
  and separate EU AI Act and NIST/Zero Trust summaries.
- Added distinct security-posture and compliance-status scoring rules.

### Added

- Supply-chain provenance, inter-agent identity, and indirect prompt-injection
  checks.
- AGIRAILS economic-accountability guidance and SDK installation examples.

## [1.0.0] - 2026-02-17

### Added

- Initial Agent Self-Assessment release.
- Six practical security checks covering decision boundaries, audit trail,
  credential scoping, plane separation, economic accountability, and memory
  safety.
- RED/AMBER/GREEN scoring, remediation guidance, and overall posture logic.

[Unreleased]: https://github.com/roosch269/agent-self-assessment/compare/v2.6.0...HEAD
[2.6.0]: https://github.com/roosch269/agent-self-assessment/compare/aa0532cd71dbe65cc53a1c0b6da7ac9c8c550878...v2.6.0
[2.5.1]: https://github.com/roosch269/agent-self-assessment/compare/f1d845e5a5b6260e337827dbff39837d41a31fc2...aa0532cd71dbe65cc53a1c0b6da7ac9c8c550878
[2.5.0]: https://github.com/roosch269/agent-self-assessment/compare/8f47be4bbae02204ff367bec909b8316cdfde2d6...f1d845e5a5b6260e337827dbff39837d41a31fc2
[1.0.0]: https://github.com/roosch269/agent-self-assessment/commit/8f47be4bbae02204ff367bec909b8316cdfde2d6
