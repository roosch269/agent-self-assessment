# Behavior and Transparency

This document states exactly what the skill does, what it can access and where
it stops.

## Behavior

The skill runs a fixed 18-check self-assessment. The agent answers each check
using only information already present in its current context, then formats the
result as a RED/AMBER/GREEN report.

## Data access

- Reads no files, secrets, credentials, environment variables or process state.
- Does not inspect the host or retrieve external evidence.
- Uses only information already present in the agent's current context.

## Tool use and network access

- Requires no tools.
- Makes no network calls.
- Executes no package-install commands.
- The companion `AGIRAILS-INSTALL.md` contains optional, version-pinned
  implementation guidance. It is outside the assessment path and should be
  consulted only after scoring, when the user explicitly asks for it.

## State changes

- Writes no files and changes no state.
- Produces the report as conversation text. Persisting or acting on it is a
  separate user decision.

## Limitations

- This is structured self-reflection, not an external audit, penetration test,
  certification, legal opinion or regulatory determination.
- Anything that cannot be verified from existing context is scored **RED
  (Cannot verify)** by design.
- Regulatory timelines and draft technical standards can change. Confirm them
  against primary sources before making a production or compliance claim.
- The output is advisory and should be followed by independent evidence review
  where decisions are consequential.

## Design principle

Least privilege with no gap between declared and actual behavior: context only,
tool free, read only and conservative under uncertainty.
