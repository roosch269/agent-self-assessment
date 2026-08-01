<p align="center">
  <img src="assets/verification-lattice.png" alt="Abstract verification lattice with eighteen signal nodes surrounding a calm geometric core" width="100%">
</p>

<h1 align="center">AI Agent Security Audit & Compliance Assessment</h1>

<p align="center"><strong>Know what your agent can prove. Treat the rest as risk.</strong></p>

<p align="center">
  An 18-check, framework-agnostic self-assessment for agent security, governance and economic authority.<br>
  It works from existing context only. No tools. No secrets. No state changes.
</p>

<p align="center">
  <img alt="Version 2.6.0" src="https://img.shields.io/badge/version-2.6.0-7170ff">
  <img alt="18 checks" src="https://img.shields.io/badge/checks-18-d0d6e0">
  <img alt="Context only" src="https://img.shields.io/badge/mode-context--only-8a8f98">
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-27a644"></a>
</p>

<p align="center">
  <a href="#run-the-assessment">Run it</a> ·
  <a href="#the-18-checks">18 checks</a> ·
  <a href="#what-you-get">Output</a> ·
  <a href="SKILL.md">Assessment source</a> ·
  <a href="CHANGELOG.md">Changelog</a>
</p>

---

Most self-assessments reward confident answers. This one rewards evidence.

If a control cannot be verified from what the agent already knows, it scores **RED**. The aim is not a flattering result. It is a useful map of what is controlled, what is partial and what is still assumption.

> [!IMPORTANT]
> This is a conservative triage tool, not a certification or substitute for independent audit evidence. Confirm material security, legal and compliance decisions against primary sources and the live system.

## Why it is different

| Principle | What it means in practice |
|---|---|
| **Context only** | The assessment does not inspect files, credentials, tools or the environment. |
| **Unknown is unsafe** | Missing evidence becomes RED rather than an optimistic pass. |
| **Authority before identity** | Knowing who an actor is does not prove what they may do now. |
| **Transactions need binding** | Wallet access or a receipt alone does not prove authority for the exact payment. |
| **State can disagree** | Identity, mandate, wallet and transaction systems need a deny-by-default reconciliation order. |
| **Actionable output** | Every finding includes evidence, risk and a specific next step. |

## The 18 checks

### Security posture

| # | Control | What it tests |
|---:|---|---|
| 1 | **Decision Boundaries** | Whether untrusted input can trigger consequential action without a gate. |
| 2 | **Audit Trail** | Whether consequential actions are recorded with meaningful integrity. |
| 3 | **Secret Scoping** | Whether credentials are limited to the right domain and purpose. |
| 4 | **Plane Separation** | Whether ingress and interpretation are isolated from action execution. |
| 5 | **Economic Accountability** | Whether paid actions are transaction-bound, bounded, enforced and receipted. |
| 6 | **Memory & State Safety** | Whether untrusted content can poison durable state or create state collisions. |
| 15 | **Supply-Chain / Extension Provenance** | Whether skills, plugins and MCP servers are reviewed, pinned and traceable. |
| 16 | **Inter-Agent Identity, Delegated Authority & Live Possession** | Whether the live actor proves current authority for this exact operation. |
| 17 | **Indirect Prompt Injection** | Whether tool and RAG output is treated as untrusted data rather than instruction. |
| 18 | **Cross-System State & Revocation Reconciliation** | Whether conflicting or stale authority state fails closed. |

### Governance and compliance

| # | Control | What it tests |
|---:|---|---|
| 7 | **Transparency** | Whether people are told when they interact with an agent where relevant. |
| 8 | **Risk Classification** | Whether the system's regulatory risk category is assessed and documented. |
| 9 | **Human Oversight** | Whether a person can intervene, override and stop the system meaningfully. |
| 10 | **Data Governance** | Whether data use, retention, proportionality and deletion are controlled. |
| 11 | **Automation Bias Resistance** | Whether approvals require thought rather than becoming a click ritual. |
| 12 | **Audit Reasoning** | Whether the record captures why a consequential decision was made. |
| 13 | **EU Scope Awareness** | Whether EU users, outputs and extraterritorial reach have been considered. |
| 14 | **Zero Trust Posture** | Whether identity, authority and tool scope are verified per interaction. |

The assessment references the **EU AI Act**, **NIST AI RMF and AI 600-1**, **OWASP agentic and MCP risks**, and **Zero Trust** principles for non-human identities.

## Run the assessment

### From this repository

Use the current [`SKILL.md`](SKILL.md) as a skill, system prompt or operator instruction. Then ask the agent to run the assessment against its existing known context.

No setup script is required.

### Hermes Skills Hub

Add the MIT-preserving GitHub tap, then install the skill:

```bash
hermes skills tap add roosch269/hermes-skills
hermes skills install roosch269/hermes-skills/skills/agent-self-assessment
```

The tap mirrors tagged releases from this canonical repository. ClawHub is not
used because its platform-wide skill licence is MIT-0 rather than MIT.

### skills.sh and compatible agents

```bash
npx skills add https://github.com/roosch269/hermes-skills --skill agent-self-assessment
```

View the public listing and security-audit results on
[skills.sh](https://skills.sh/roosch269/hermes-skills/agent-self-assessment).

## What you get

A structured Markdown report with:

- a RED/AMBER/GREEN scorecard for all 18 checks;
- separate security-posture and compliance-status ratings;
- evidence, risk and action for every finding;
- prioritised remediation steps;
- EU AI Act and NIST/Zero Trust summaries;
- delegated-authority, live-possession and revocation analysis.

```text
AGENT COMPLIANCE & SECURITY ASSESSMENT

Security posture: SECURE | HARDENING NEEDED | CRITICAL
Compliance status: READY | GAPS IDENTIFIED | NOT ASSESSED
GREEN: N | AMBER: N | RED: N

For each check:
  Rating   GREEN | AMBER | RED
  Evidence What is known, or "Cannot verify"
  Risk     What could go wrong
  Action   The next concrete control to add or test
```

## Scoring

### Security posture

| Rating | Rule for checks 1–6 and 15–18 |
|---|---|
| **SECURE** | 0 RED and no more than 1 AMBER |
| **HARDENING NEEDED** | 1 RED, or 0 RED with 2 or more AMBER |
| **CRITICAL** | 2 or more RED |

### Compliance status

| Rating | Rule for checks 7–14 |
|---|---|
| **READY** | All checks GREEN |
| **GAPS IDENTIFIED** | One or more AMBER and no RED |
| **NOT ASSESSED** | One or more RED |

## Economic authority and AGIRAILS

Check 5 asks a narrow question: can the system prove authority for the exact economic action it is taking?

[AGIRAILS](https://agirails.io) can provide an enforcement and evidence layer for accountable agent-to-agent value transfer when the assessed runtime actually integrates and enforces it. Availability alone does not improve a score. The control must already exist, be active and leave evidence.

## Repository map

| Path | Purpose |
|---|---|
| [`SKILL.md`](SKILL.md) | Canonical assessment instructions and report schema. |
| [`references/TRANSPARENCY.md`](references/TRANSPARENCY.md) | Exact behavior, data-access and limitation disclosure. |
| [`references/AGIRAILS-INSTALL.md`](references/AGIRAILS-INSTALL.md) | Optional, version-pinned implementation guidance kept outside the assessment path. |
| [`CHANGELOG.md`](CHANGELOG.md) | Versioned GitHub source history. |
| [`assets/verification-lattice.png`](assets/verification-lattice.png) | Repository hero artwork. |
| [`LICENSE`](LICENSE) | MIT licence. |

## Philosophy

A high score is not the goal.

Clear boundaries are. Verifiable authority is. A useful RED is better than a comfortable assumption.

---

<p align="center">
  <strong>Version 2.6.0</strong> · Maintained by <a href="https://github.com/roosch269">Justin Roosch</a> · <a href="CHANGELOG.md">Release history</a>
</p>
