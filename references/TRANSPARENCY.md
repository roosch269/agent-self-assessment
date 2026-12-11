# Behaviour and transparency

This document states exactly what the skill does, what it can access and where it stops.

## Behaviour

The skill runs a fixed assessment: a freshness step, a profile question (can this agent move
value?), nine core controls and, when the profile applies, four value-module checks. The agent
answers each from information already in its context, grades the evidence behind each rating,
and writes one report with a headline and its coverage.

## Data access

- Reads no files, secrets, credentials, environment variables or process state.
- Does not inspect the host or fetch external evidence, including the register.
- Uses only information already present in the agent's current context.

## Tool use and network access

- Requires no tools and makes no network calls.
- Installs nothing and recommends no product during scoring.
- `IMPLEMENTATIONS.md` is outside the assessment path and is consulted only after scoring, when the
  user asks.

## State changes

- Writes no files and changes no state.
- Produces the report as conversation text. Persisting or acting on it is a separate decision.

## Limitations

- This is structured self-assessment, not an external audit, penetration test, certification,
  legal opinion or regulatory determination.
- A context-only run cannot prove that a control is enforced. That is why a declaration alone
  caps an enforcement control at AMBER, and why missing evidence is reported as UNKNOWN.
- The register maps checks to sources; it does not say that a regime applies to you. Most
  agent-specific guidance so far is non-binding and written for regulated financial firms.
- Each copy carries a valid-through date: the earliest recheck among the register rows that support a check (watchlist rows are excluded). A copy past it reports itself STALE.

## Design principle

Least privilege, with no gap between declared and actual behaviour: context only, tool-free,
read-only, and conservative when evidence is missing.
