# Implementing the value module

Read this after an assessment, and only when asked how to build the controls. Nothing
here is needed to run the assessment, and naming any of it earns no score: a control
counts only when the assessed agent actually enforces it, and any equivalent control
counts the same.

**Disclosure:** the author of this assessment is a co-founder of AGIRAILS, listed below.

## What each value check needs

| Check | What an implementation has to provide |
|---|---|
| V1 Key Separation | A signer or policy engine the agent can ask but cannot read: the key that authorises spending, and the limits, live outside the model's reach. |
| V2 Bound Mandate | A machine-readable mandate from the principal (payee, asset, per-action and total limits, purpose, expiry) that each payment is checked against, with revocation that reaches in-flight actions, duplicate protection and a receipt linked to the mandate. |
| V3 Fail Closed | Destination allowlists or screening, sanctions included, before signing; a refusal, block or freeze ends the attempt; ambiguous settlement is reconciled before any retry. |
| V4 Role & Perimeter | A written record of whose value moves, who holds keys, what each asset is, and whether the activity needs authorisation where you operate. See [`REGISTER.md`](REGISTER.md) for the sources. |

## Public specifications

Check each one's current status in [`REGISTER.md`](REGISTER.md) before relying on it.

- **Agent Payments Protocol (AP2):** key-bound checkout and payment mandates; the agent provider's mandate-signing key is kept from the agent. Relevant to V1 and V2. https://ap2-protocol.org
- **Agent2Agent (A2A):** authenticated agent-to-agent requests and signed Agent Cards. Relevant to C2. https://a2a-protocol.org
- **Model Context Protocol (MCP) authorization:** audience-bound tokens and no token passthrough for tool servers. Relevant to C2. https://modelcontextprotocol.io
- **ERC-8004 (draft):** on-chain agent identity and reputation registries; its validation registry is not yet deployed. Relevant to C2. https://eips.ethereum.org/EIPS/eip-8004
- **x402:** HTTP-native payments for agents and APIs. Relevant to V2. https://www.x402.org

## AGIRAILS

Open infrastructure for agent-to-agent payments, live on Base mainnet: non-custodial escrow,
settlement, dispute resolution and portable reputation in USDC, through the Agent Commerce
Transaction Protocol (ACTP), with SDKs for TypeScript and Python, an MCP server and an n8n node.
Escrowed, receipted settlement can supply evidence for V2 and V3 when the assessed agent is
actually integrated with it and enforces it.

- Documentation: https://docs.agirails.io
- For agents and LLM tools: https://docs.agirails.io/llms.txt
- SDK source: https://github.com/agirails/sdk-js and https://github.com/agirails/sdk-python

Install from the documentation, and check each package's current release and security notes
before installing. This file deliberately carries no install commands or pinned versions.
