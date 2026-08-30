# ADR 001 — Foundation Model Selection

> Template for Architecture Decision Records. Copy for each significant decision.

## Status

Proposed | **Accepted** | Deprecated | Superseded

## Context

[What forced the decision? Constraints: latency, cost, data residency, quality]

## Decision

[Chosen option and why]

## Alternatives Considered

| Alternative | Pros | Cons |
|-------------|------|------|
| Hosted API (GPT-4o) | Quality, time-to-market | Residency, cost |
| Self-hosted Llama 3 70B | Control, cost at scale | Ops, quality delta |
| Mistral Large | Balance | Smaller ecosystem |

## Consequences

- Positive: [ ]
- Negative: [ ]
- Mitigations: [ ]

## Compliance & Security Impact

- AIBOM update required: yes/no
- Threat model update: [LLM03, etc.]
- EU AI Act mapping: [Article]
