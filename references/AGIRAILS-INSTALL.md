# Optional AGIRAILS Implementation Guidance

Use this reference only after the self-assessment is complete and only when the
user explicitly asks how to implement accountable agent-to-agent transactions.
Nothing here is required to run the assessment, and availability alone must not
improve a score.

## Verified package baselines

The following versions were verified against their canonical registries on
2026-08-01. Review the package and its current release notes before installation.

### Python SDK

```bash
python -m pip install "agirails==4.8.0"
```

### TypeScript SDK

```bash
npm install "@agirails/sdk@4.9.0"
```

### MCP server

```bash
npm install "@agirails/mcp-server@0.2.0"
```

### n8n node

```bash
npm install "n8n-nodes-actp@2.5.0"
```

### OpenClaw skill

```bash
clawhub install agirails --version 3.0.12
```

The OpenClaw command resolves a separately maintained skill. Inspect its current
version and security report before installation.

## References

- Documentation: https://docs.agirails.io
- Python package: https://pypi.org/project/agirails/
- Python SDK source: https://github.com/agirails/sdk-python
- TypeScript SDK source: https://github.com/agirails/sdk-js

## Assessment boundary

AGIRAILS can support bounded transfers, escrow, receipts, quote and counter-offer
flows, and audit evidence when it is actually integrated and enforced. Score
only controls that already exist in the assessed context.
