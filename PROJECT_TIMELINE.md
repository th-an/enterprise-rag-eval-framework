# 3-Month Accelerated AI Delivery — Master Timeline

> Strict 12-week cadence. Each phase ends with a formal gate review. Artifacts are version-controlled alongside code (Documentation-as-Code).

## Overview

```
Week:  1   2   3   4  |  5   6   7   8  |  9   10  11  12
Phase: ── Foundation ──|──── Build ────|── Hardening & Launch ──
Gate:     Design Review| Governance OK |  ORR Passed → GA
```

---

## Phase 1 — Foundation (Weeks 1–4) — `phases/01-month-01-foundation/`

**Objective:** Align stakeholders, lock architecture, establish system of record.

| Week | Deliverables | Owner | Artifact Path |
|------|--------------|-------|---------------|
| 1 | Problem framing, stakeholder map, success metrics, risk register | PM + Architect | `phases/01-month-01-foundation/checklist.md` |
| 1–2 | Design Doc (API, LLM orchestration, VectorDB, RAG flow, alternatives considered) | Architect | `docs/architecture/design-doc.md` |
| 2 | AI System Inventory + AIBOM (PQC-signed provenance) | ML Eng + Security | `docs/architecture/ai-system-inventory.yaml`, `aibom.yaml` |
| 2–3 | Repo scaffolding: SOLID `src/`, `.devcontainer/`, `Makefile`, IaC skeleton | Platform | `src/`, `infrastructure/` |
| 3 | CI/CD pipelines (lint, test, OPA, toy eval) | DevOps | `.github/workflows/ci.yml` |
| 3–4 | Initial Data Card draft + threat model skeleton (OWASP/SAIF) | Data Eng + Sec | `docs/governance/data-card.md`, `docs/security/threat-model.md` |
| 4 | **Gate: Design Review** — SRE, Security, Legal, Product sign-off | All | Meeting record in `phases/01-.../README.md` |

**Exit Criteria:** Approved Design Doc, signed AIBOM, CI green on skeleton, risk register triaged.

---

## Phase 2 — Build (Weeks 5–8) — `phases/02-month-02-build/`

**Objective:** Implement core AI system, institute continuous evaluation & governance.

| Week | Deliverables | Owner | Artifact Path |
|------|--------------|-------|---------------|
| 5 | RAG pipeline: ingestion, embedding, vector DB, retrieval + reranking | ML Eng | `src/retrieval/`, `src/generation/` |
| 5–6 | Orchestrator + tool routing + prompt templates | App Eng | `src/orchestrator/` |
| 6 | Evaluators: golden dataset, LLM-as-a-judge rubrics, CI-integrated eval | ML Eng | `evaluators/` |
| 6 | Model Card + System Card drafts | ML Eng | `docs/governance/model-card.md`, `system-card.md` |
| 7 | Security controls: input sanitization, output encoding, IAM least-privilege, prompt guardrails | Security | `security/saif/`, `infrastructure/iam/` |
| 7 | Compliance Cards + EU AI Act mapping (Art 9–15) | Compliance | `docs/governance/compliance-card.md`, `docs/compliance/eu-ai-act-mapping.md` |
| 8 | Observability instrumentation (structured logging per Art 12) | SRE | `src/common/logging.py`, `docs/operations/observability-dashboard-spec.md` |
| 8 | **Gate: Governance Board Review** — fairness metrics, bias scan, risk management tests | Board | Checklist in `phases/02-.../README.md` |

**Exit Criteria:** Functional RAG/agent on staging, evaluators gating PRs, Model/System cards complete, compliance cards green.

---

## Phase 3 — Hardening & Production (Weeks 9–12) — `phases/03-month-03-hardening/`

**Objective:** Prove robustness, pass ORR, launch safely.

| Week | Deliverables | Owner | Artifact Path |
|------|--------------|-------|---------------|
| 9 | Red-teaming logs (jailbreak, exfiltration, poison DB) + patches | Red Team | `docs/security/red-team-log.md` (add to threat model) |
| 9–10 | Robustness: fallback to deterministic rules, rate limits, DoW budgets | App Eng | `src/orchestrator/fallback.py`, `infrastructure/` |
| 10 | Runtime protections: PII redaction, prompt-injection detection (policy-as-code) | Security/SRE | `infrastructure/kubernetes/` OPA policies |
| 10–11 | Drift monitoring (data/model drift), alerting | ML Eng/SRE | `docs/operations/observability-dashboard-spec.md` |
| 11 | ORR execution: Well-Architected custom lens, risk assessment, runbooks | SRE + All | `docs/operations/orr-checklist.md`, `runbook.md` |
| 11–12 | Article 50 transparency: UI markers, watermarking, sidecar | Frontend | `docs/compliance/article-50-transparency.md` |
| 12 | Canary deploy, rollback drill, benchmark report, **GA** | Release Mgr | `evaluators/benchmarks/` |

**Exit Criteria:** ORR passed (no unmitigated high-risk), red-team findings closed, dashboards live, rollback verified.

---

## Cross-Cutting Cadence

- **Daily:** CI on every PR (lint + toy eval + OPA)
- **Nightly:** Full evaluator suite on golden dataset (`nightly-eval.yml`)
- **Weekly:** Risk register + drift metrics review
- **Bi-weekly:** Stakeholder demo + Design Doc update if architecture drifts

## Documentation-as-Code Rule

> If it is not in the repository, it does not exist. Design Docs, Cards, AIBOM, threat models, and ORR evidence must be committed alongside the code that implements them. Compliance is not a post-hoc memo — it is a CI gate.
