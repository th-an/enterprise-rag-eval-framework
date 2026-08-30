# OWASP Top 10 for LLM — Deployment Gate Checklist

> Each item requires evidence path + sign-off. No GA if any HIGH is unmitigated.

- [ ] **LLM01 Prompt Injection** — Evidence: `src/orchestrator/guardrails.py`, tests `tests/test_injection.py` | Owner: AppSec | Risk: HIGH
- [ ] **LLM02 Insecure Output Handling** — Evidence: `src/common/sanitize.py`, downstream parameterization audit | HIGH
- [ ] **LLM03 Supply Chain** — Evidence: `docs/architecture/aibom.yaml` PQC-signed, `requirements.txt` pinned, `pip-audit` clean | HIGH
- [ ] **LLM04 Data/Model Poisoning** — Evidence: ingestion validation `src/retrieval/ingest.py`, provider attestation | MEDIUM
- [ ] **LLM05 Improper Output Handling** — Evidence: least-privilege review `infrastructure/iam/` | HIGH
- [ ] **LLM06 Excessive Agency** — Evidence: agent runs in user context, no autonomous writes, approval gate for critical actions | HIGH
- [ ] **LLM07 System Prompt Leakage** — Evidence: prompt audit (no secrets), error handling review | MEDIUM
- [ ] **LLM08 Vector & Embedding Weaknesses** — Evidence: Vector DB ACL `infrastructure/terraform/vector-db.tf`, ingestion sanitization | HIGH
- [ ] **LLM09 Misinformation** — Evidence: verifier `src/generation/verifier.py`, grounding eval ≥0.90 | HIGH
- [ ] **LLM10 Unrestricted Consumption** — Evidence: rate limits `src/api/middleware.py`, context cap, budget alerts | MEDIUM

## Sign-off

| Reviewer | Date | Result |
|----------|------|--------|
| AppSec |  |  |
| ML Eng |  |  |
| SRE |  |  |
