# Phase 3 — Hardening & Production (Weeks 9–12)

> Theme: *Prove robustness, pass ORR, launch safely.*
> Gate: **ORR Passed → GA** (Week 12).

## Objectives

- Red-team offensive evaluation + patches
- Runtime protections (PII redaction, injection detection) as policy-as-code
- Fallbacks, rate limits, DoW budgets
- Drift monitoring with retraining triggers
- ORR execution (Well-Architected lens), runbooks, canary rollout

## Key Artifacts

| Artifact | Path | Owner |
|----------|------|-------|
| Red-team log | `docs/security/red-team-log.md` | Red Team |
| Fallback & limits | `src/orchestrator/fallback.py`, `src/api/middleware.py` | App Eng |
| Runtime protections | `infrastructure/kubernetes/` OPA | Security/SRE |
| ORR checklist + lens | `docs/operations/orr-checklist.md`, `orr-lens.json` | SRE |
| Article 50 markers | `docs/compliance/article-50-transparency.md` | Frontend |
| Benchmark report | `evaluators/benchmarks/report-*.md` | ML Eng |

## Exit Gate — ORR Checklist

See `docs/operations/orr-checklist.md`. No High without mitigation → launch blocked.

## Launch Sequence

1. Red-team findings closed, re-tested
2. ORR passed, risk assessment signed
3. Canary 5% (monitor grounding/latency) → 50% → 100%
4. Rollback drill completed
5. GA declared, handover to on-call, dashboards live
