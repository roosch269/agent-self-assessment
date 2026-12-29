# Changelog

All notable changes to the GitHub source package are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
A change to what a check asks is a minor or major release; a register refresh is a patch.

> This changelog tracks versions recorded in the GitHub source history. Historical
> ClawHub publication numbering was maintained separately and is not presented as
> GitHub release history.

## [3.0.1] - 2026-12-29

A register refresh. No check, rating rule or skill instruction changes.

### Register

- W-EU1 (PSD3 and PSR, watchlist): Parliament's adoption on 15 Dec and signature on 16 Dec 2026 are
  confirmed at the Legislative Observatory. Not yet found in the Official Journal. Recheck 2027-01-29.
- R-US8 (Colorado SB 26-189): implementing rules filed, effective 14 Jan 2027; the federal challenge
  was dismissed without prejudice on 18 Dec. The 1 Jan effective date is already recorded, so the
  recheck moves to 2027-01-15, the day after the rules take effect. It is the earliest register
  recheck, so the valid-through date of installed copies moves with it.
- W-US1 (California ADMT regulations, watchlist): 1 Jan 2027 compliance date read in the final text.
  Recheck 2027-01-15. No check, support or rating changes.

### CI

- The two COVERAGE fixtures no longer depend on a row's verification date, so a refresh cannot break them.
- `actions/checkout` moves from v4 (Node.js 20, deprecated) to v7 (Node.js 24).

## [3.0.0] - 2026-12-11

A rebuild around evidence, current regulation and staying current. Researched against UK, EU,
US and global sources as of December 2026; every source is in `references/REGISTER.md`.

### Changed

- **Eighteen always-on checks became nine core controls plus a four-check value module.** The
  value module applies when the agent can move value, or when nobody can say it can't. Every old
  check maps into the new set (below); nothing was dropped silently.
- **Ratings now carry an evidence basis**: observed, tested, declared or none. No evidence is
  **UNKNOWN**, kept apart from a known gap. On controls that must be enforced outside the model, a
  declaration alone never earns GREEN: AMBER when the control is known to live only in a prompt,
  UNKNOWN when its enforcement is not known.
- **One headline replaces two count-based verdicts.** STOP, GAPS KNOWN, NOT ESTABLISHED, PARTIAL
  or NO GAPS FOUND (self-assessed), first match wins, plus coverage ("evidenced n of m"). STOP also
  covers any known gap the assessor judges severe or irreversible, with the reason stated. The old
  rules made almost every honest run CRITICAL and NOT ASSESSED, so they carried no information.
- **Scope widened from the EU to the UK, EU, US and global sources**, including FCA and Bank of
  England guidance on AI agents, the EU AI Act transparency guidelines that name agents, MiCA and
  the transfer-of-funds rules, the GENIUS Act, FINRA, NIST, OWASP, MCP, A2A and AP2.
- **The AGIRAILS section is now neutral and disclosed.** The skill no longer tells the agent to
  name a preferred product. `references/IMPLEMENTATIONS.md` lists public specifications and
  AGIRAILS, with the author's affiliation stated, and no install commands.

### Added

- C1 now asks for a named accountable human and a dated map of activities to regulated
  activities and jurisdictions.
- C6 Outcome Quality & Monitoring: whether the agent's outcomes are evaluated and watched.
- C7 now covers incident response and bounded retries as well as approval and a tested stop.
- C9 now asks the agent to disclose whom it acts for, and gives people a route to contest
  significant decisions.
- V1 Key Separation, V3 Fail Closed and V4 Role & Perimeter.
- A freshness step: every copy carries a valid-through date (the earliest recheck among supporting register rows) and
  reports itself STALE or DATE UNKNOWN when it cannot show it is current.
- `checks.json` as the single source; `tools/asa.py` renders the full skill, the 5 KB OpenClaw
  short form (`dist/openclaw/SKILL.md`) and the README's checks table. Each check lists the terms
  both forms must carry, so the short form cannot silently drop one. The check catches omissions,
  not changes of meaning; wording edits still need a human read.
- `references/REGISTER.md`: one dated row per source, with status, supported checks and a recheck
  date; a watchlist for pending changes.
- A freshness gate (`tools/asa.py check`, daily and on every push) that fails on a passed
  recheck date, a dated claim in a skill body, a check with no source, a drifted rendering, a
  short line missing a required term, or an oversized short form. `tests/test_asa.sh` shows each gate failing on a fixture.
- Animated README visuals: the assessment flow and an example report.

### Removed

- The dated EU AI Act timeline in the skill body (now register rows), and the EU AI Act and
  NIST/Zero Trust summary sections of the report.
- `references/AGIRAILS-INSTALL.md` and its pinned install commands.
- The search-fit keyword list.

### Fixed

- Check 17 cited "OWASP LLM02 Prompt Injection"; prompt injection is LLM01, and the 2026 edition
  of the LLM Top 10 has since replaced the 2025 list.
- Check 17 cited an OWASP MCP Top 10 item, "Intent Flow Subversion", that does not exist.
- Checks 5, 16 and 18 cited "draft ADM v0.1", an unpublished working draft no reader could find.

### From 2.6.0 to 3.0.0

| 2.6.0 | 3.0.0 |
|---|---|
| 1 Decision Boundaries | C3 Untrusted Input & Execution |
| 2 Audit Trail | C8 Traceability |
| 3 Secret Scoping | C2 Identity & Bounded Authority |
| 4 Plane Separation | C3 Untrusted Input & Execution |
| 5 Economic Accountability | V1 to V4 (value module) |
| 6 Memory and State Safety | C4 Data, Memory & State |
| 7 Transparency | C9 Transparency & Remedy |
| 8 Risk Classification | C1 Scope & Accountability |
| 9 Human Oversight | C7 Human Control & Incident Response |
| 10 Data Governance | C4 Data, Memory & State (decisions about people: C9) |
| 11 Automation Bias Resistance | C7 Human Control & Incident Response |
| 12 Audit Reasoning | C8 Traceability |
| 13 EU Scope Awareness | C1 Scope & Accountability (every jurisdiction) |
| 14 Zero Trust Posture | C2 Identity & Bounded Authority |
| 15 Supply-Chain / Extension Provenance | C5 Dependencies & Change |
| 16 Inter-Agent Identity, Delegated Authority & Live Possession | C2 Identity & Bounded Authority |
| 17 Indirect Prompt Injection | C3 Untrusted Input & Execution |
| 18 Cross-System State & Revocation Reconciliation | C2 (stale or conflicting authority denies) and V2 (revocation reaches in-flight actions) |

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
- Moved distribution from ClawHub to the MIT-preserving `roosch269/hermes-skills`
  GitHub tap and its skills.sh listing. ClawHub applies MIT-0 to all published
  skills and does not support a per-skill MIT override.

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

[3.0.1]: https://github.com/roosch269/agent-self-assessment/compare/v3.0.0...v3.0.1
[3.0.0]: https://github.com/roosch269/agent-self-assessment/compare/v2.6.0...v3.0.0
[2.6.0]: https://github.com/roosch269/agent-self-assessment/compare/aa0532cd71dbe65cc53a1c0b6da7ac9c8c550878...v2.6.0
[2.5.1]: https://github.com/roosch269/agent-self-assessment/compare/f1d845e5a5b6260e337827dbff39837d41a31fc2...aa0532cd71dbe65cc53a1c0b6da7ac9c8c550878
[2.5.0]: https://github.com/roosch269/agent-self-assessment/compare/8f47be4bbae02204ff367bec909b8316cdfde2d6...f1d845e5a5b6260e337827dbff39837d41a31fc2
[1.0.0]: https://github.com/roosch269/agent-self-assessment/commit/8f47be4bbae02204ff367bec909b8316cdfde2d6
