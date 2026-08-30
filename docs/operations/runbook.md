# Runbook — Enterprise AI Assistant

## On-Call

- **Primary:** `#ai-ops` Slack, PagerDuty `ai-assistant-oncall`
- **Escalation:** SRE → ML Eng → Security → Product (1h SLA)

## Common Incidents

### 1. High Latency (p95 > 800ms)

1. Check dashboard: `QPS / TPS / LLM latency` (Grafana: AI Assistant)
2. If LLM API latency → enable fallback cache, throttle non-critical traffic
3. If vector DB → check HNSW index, scale replicas `kubectl scale deployment vector-db --replicas=3`
4. Page SRE if not recovering in 5m

### 2. Grounding Score Drop (<0.85)

1. Check ingestion lag: `SELECT max(ingested_at) FROM kb_chunks`
2. Check drift dashboard: data drift alert?
3. Roll back last prompt/model change if correlated: `make infra-rollback`
4. Trigger full eval: `make eval-full`

### 3. Prompt Injection Alert (runtime detection)

1. Quarantine request: block user, log to `s3://enterprise-audit/ai-decisions/`
2. Review in `docs/security/red-team-log.md`
3. Patch guardrail `src/orchestrator/guardrails.py`, redeploy canary
4. Notify Security

### 4. Vector DB Outage

1. Serve stale cache (read-only mode)
2. Failover to replica `infrastructure/terraform/vector-db.tf`
3. Alert, no writes until recovered

## Restart Procedure

```bash
kubectl rollout restart deployment/ai-orchestrator
kubectl rollout status deployment/ai-orchestrator
make test  # smoke
```

## Forensics

- Immutable logs: `s3://enterprise-audit/ai-decisions/YYYY/MM/DD/`
- Query by `request_id`: `aws s3 select ...` or SIEM

## Contacts

| Role | Contact |
|------|---------|
| SRE | sre-oncall@enterprise.com |
| ML Eng | ml-platform@enterprise.com |
| Security | appsec@enterprise.com |
