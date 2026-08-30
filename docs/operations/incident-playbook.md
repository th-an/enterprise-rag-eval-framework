# Incident Playbook — AI-Specific Scenarios

## Severity Definitions

| Sev | Description | Example |
|-----|-------------|---------|
| 1 | Data breach / exfiltration | System prompt leakage, PII leak via LLM |
| 2 | Service degraded, fallback active | Grounding collapse, DB outage |
| 3 | Non-critical regression | Latency spike, cost overrun |

## Playbook: Prompt Injection (LLM01)

1. Detect: runtime injection detector alerts (WAF + guardrail)
2. Contain: block source IP/user, quarantine retrieved doc if indirect
3. Eradicate: sanitize ingestion source, update `guardrails.py`
4. Recover: canary deploy, monitor
5. Lessons: update threat model + red-team log

## Playbook: Data Poisoning (LLM04/08)

1. Detect: drift alert, eval regression, manual report
2. Contain: quarantine dataset snapshot, block ingestion
3. Eradicate: revert to last clean snapshot (hash-verified), re-sign AIBOM
4. Recover: re-ingest, re-eval, ORR re-check
5. Lessons: tighten validation pipeline

## Playbook: Model Evasion / Hallucination Storm (LLM09)

1. Detect: grounding verifier threshold breaches spike
2. Contain: enable strict fallback (abstain + human escalation)
3. Eradicate: roll back prompt/model, investigate data drift
4. Recover: re-benchmark

## Communication

- Internal: `#incident-*` Slack, status page
- External: per comms policy if PII/customer impact
- Post-incident: COE report within 5 business days, linked in `docs/operations/coe/`
