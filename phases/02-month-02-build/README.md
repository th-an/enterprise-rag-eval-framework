# Phase 2 — Build (Weeks 5–8)

> Theme: *Implement, evaluate, govern.*
> Gate: **Governance Board Sign-off** (Week 8) — fairness, bias, risk management.

## Objectives

- Functional RAG/agent on staging
- Evaluators gating every PR (toy) + nightly golden benchmarking
- Model / System Cards complete with fairness metrics
- Security controls (OWASP mitigations, IAM least-privilege) implemented
- Compliance Cards + EU AI Act mapping green
- Structured logging (Art 12) instrumented

## Key Artifacts

| Artifact | Path | Owner |
|----------|------|-------|
| RAG pipeline | `src/retrieval/`, `src/generation/` | ML Eng |
| Orchestrator | `src/orchestrator/` | App Eng |
| Evaluators | `evaluators/` | ML Eng |
| Model / System Cards | `docs/governance/` | ML Eng |
| SAIF controls | `security/saif/` | Security |
| Compliance Card | `docs/governance/compliance-card.json` | Compliance |

## Exit Gate — Governance Review Checklist

- [ ] RAG pipeline demoed on staging with golden queries
- [ ] Toy evaluator gates PRs; nightly golden eval stable (no regression > threshold)
- [ ] Model Card fairness metrics documented and within thresholds
- [ ] System Card describes orchestrator + tools + fallbacks
- [ ] OWASP LLM01–10 mitigations implemented and evidenced
- [ ] Compliance Card `overall: compliant` via automated check
- [ ] Structured logging verified (one event per decision, immutable store)

## Action Items (fill at gate)

-
