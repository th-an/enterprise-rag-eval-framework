# Operational Readiness Review (ORR) — Checklist & Custom Lens

> **Gate:** No GA without ORR pass. High-risk without mitigation = hard launch block.
> Implements AWS Well-Architected custom lens (JSON at `docs/operations/orr-lens.json`).

## 1. Architecture & Resilience

- [ ] Dependencies, scaling, and "defense against customers" documented?
  - Evidence: `docs/architecture/design-doc.md` §6, `infrastructure/terraform/` autoscaling
- [ ] Failure modes of embedding DB, LLM API, reranker enumerated?
  - What happens if vector DB is down? LLM API outage? → fallback in `src/orchestrator/fallback.py`
- [ ] Capacity plan: QPS/TPS, context window, cost budget?
- [ ] Chaos / failure injection tested?

## 2. Release Quality & Deployment Safety

- [ ] CI/CD automates lint → test → eval → OPA → compliance?
  - Evidence: `.github/workflows/ci.yml`, `nightly-eval.yml`
- [ ] Canary deployment (5% → 50% → 100%) + automated rollback?
  - Evidence: `infrastructure/kubernetes/deployment.yaml` (canary), rollback runbook
- [ ] Model / prompt updates versioned and canary-gated?
  - Evidence: AIBOM version, prompt template version, eval gate

## 3. Event & Incident Management

- [ ] Runbook exists: paging, blast radius containment, restart, forensics?
  - Evidence: `docs/operations/runbook.md`
- [ ] Playbook for AI-specific incidents (prompt injection, poisoning)?
  - Evidence: `docs/operations/incident-playbook.md`
- [ ] On-call rotation + escalation defined? PagerDuty integrated?
- [ ] Post-incident COE process defined?

## 4. Observability & Dashboards

- [ ] Metrics: QPS, latency (p50/p95/p99), TPS, grounding score, cost?
- [ ] Alerts fire when thresholds breached? (latency, drift, cost)
  - Evidence: `docs/operations/observability-dashboard-spec.md`
- [ ] Structured logging per AI decision (Art 12): input, output, timestamp, model version?
  - Evidence: `src/common/logging.py` → `s3://enterprise-audit/ai-decisions/`
- [ ] Drift monitoring (data/model) with retraining trigger?
- [ ] Dashboards reviewed in ORR meeting?

## 5. Security & Compliance

- [ ] OWASP LLM Top 10 checklist signed? `docs/security/owasp-llm-top10-checklist.md`
- [ ] SAIF controls.yaml enforced via OPA? `security/saif/policy.rego`
- [ ] Data Card, Model Card, System Card, Compliance Card complete?
- [ ] AIBOM PQC-signed? `docs/architecture/aibom.yaml`
- [ ] Article 50 markers verified? `docs/compliance/article-50-transparency.md`

## Risk Assessment

| ID | Finding | Severity | Mitigation | Owner | Status |
|----|---------|----------|------------|-------|--------|
| R-001 | _Example: No fallback for LLM timeout_ | High | Implement `fallback.py` | App Eng | Open |

> **All High without mitigation → launch BLOCKED.**

## Sign-off

| Role | Name | Date | Pass/Fail |
|------|------|------|-----------|
| SRE |  |  |  |
| Security |  |  |  |
| ML Eng |  |  |  |
| Product |  |  |  |
| Compliance |  |  |  |
