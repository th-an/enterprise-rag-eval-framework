# Phase 3 Checklist — Week-by-Week

## Week 9 — Red-Teaming

- [ ] Red-team exercises: jailbreak, indirect injection, tool exfiltration, DB poison, DoW
- [ ] Findings logged in `docs/security/red-team-log.md` with severity
- [ ] Patches implemented: guardrails, sanitization, ACL, rate limits
- [ ] Re-test until all High closed
- [ ] Update threat model with lessons learned

## Week 10 — Robustness & Runtime

- [ ] Fallback to deterministic rules on unparseable/timeout/low grounding
- [ ] API rate limits (10 req/s/user), context window cap, per-session cost budget
- [ ] Runtime PII redaction pre-LLM (`src/common/pii_redactor.py`)
- [ ] Runtime prompt-injection detection (WAF + guardrail)
- [ ] OPA policies deployed in `infrastructure/kubernetes/` (policy-as-code)
- [ ] Chaos test: vector DB outage, LLM timeout — fallback verified

## Week 11 — Drift & ORR

- [ ] Drift monitoring (PSI/KS) for data + model, alerts to PagerDuty
- [ ] Observability dashboards live: QPS, latency, TPS, grounding, cost, drift
- [ ] Runbook + incident playbook reviewed and tested
- [ ] ORR executed via custom lens `docs/operations/orr-lens.json`
- [ ] Risk assessment completed, action items prioritized
- [ ] Article 50 markers verified (UI banner, header, sidecar, watermark)

## Week 12 — Launch

- [ ] Benchmark report `evaluators/benchmarks/report-*.md` with ROC/confusion matrix
- [ ] Canary deploy: 5% → 50% → 100% with automated rollback ready
- [ ] Rollback drill completed
- [ ] ORR sign-offs: SRE, Security, ML Eng, Product, Compliance
- [ ] **GA** — handover to on-call, COE process briefed
