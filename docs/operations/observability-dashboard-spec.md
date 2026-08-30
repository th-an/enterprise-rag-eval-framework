# Observability — Dashboard & Alert Spec

## Metrics (per ORR)

| Metric | Source | Dashboard Panel | Alert Threshold |
|--------|--------|----------------|-----------------|
| QPS | API gateway | Grafana: AI-QPS | > 120% baseline → scale |
| Latency p50/p95/p99 | Orchestrator | Grafana: Latency | p95 > 800ms → page |
| Tokens per second (TPS) | Generation service | Grafana: TPS | > budget → throttle |
| Grounding score | Verifier | Grafana: Grounding | <0.85 → warn, <0.70 → page |
| Hallucination rate | Nightly eval | Grafana: Quality | >2% → investigate |
| Cost per 1k tokens | Billing export | Grafana: Cost | > budget → alert finance |
| Drift (data/model) | Drift monitor | Grafana: Drift | PSI >0.2 → retrain trigger |
| Prompt injection attempts | WAF + guardrail | SIEM | Any → sec alert |
| Vector DB health | pgvector metrics | Grafana: DB | Replication lag >5s → page |

## Logging (EU AI Act Art 12)

- **Structured event per AI decision:**
  ```json
  {"request_id": "uuid", "input": "...", "output": "...", "model_version": "gpt-4o:2026-05-13", "timestamp": "2026-..Z", "grounding_score": 0.92, "user_id": "hash"}
  ```
- **Sink:** `s3://enterprise-audit/ai-decisions/` (immutable, 7y retention) + SIEM
- **Code:** `src/common/logging.py`

## Runtime Protections (Policy-as-Code)

- PII redaction pre-LLM: `src/common/pii_redactor.py` (Presidio)
- Prompt injection detection: `src/orchestrator/guardrails.py` + WAF
- Drift monitoring: `src/common/drift_monitor.py` (PSI / KS test) → PagerDuty

## Infra

- Terraform: `infrastructure/terraform/observability.tf`
- K8s: `infrastructure/kubernetes/servicemonitor.yaml`
