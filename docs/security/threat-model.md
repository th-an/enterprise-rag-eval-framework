# Threat Model — Enterprise AI Assistant

> Frameworks: OWASP Top 10 for LLM Applications v2025, MITRE ATLAS, Google SAIF.
> Review cadence: every sprint + on new integration.

## 1. System Boundaries

- Trust boundary 1: User input → API Gateway (untrusted)
- Trust boundary 2: Retrieved docs → Orchestrator (untrusted — LLM01/LLM08)
- Trust boundary 3: LLM output → downstream tools (untrusted — LLM02/05)

## 2. OWASP LLM Top 10 Coverage

| ID | Vulnerability | Threat | Mitigation Artifact | Status |
|----|---------------|--------|---------------------|--------|
| LLM01 | Prompt Injection | Override instructions via direct or indirect payload | Input segregation, guardrails `src/orchestrator/guardrails.py`, external source quarantine | ✅ |
| LLM02 | Insecure Output Handling | XSS/SSRF via unsanitized LLM output | Output sanitization + parameterization at every sink `src/common/sanitize.py` | ✅ |
| LLM03 | Supply Chain Vulnerabilities | Poisoned model/dataset, typosquat | AIBOM `docs/architecture/aibom.yaml`, pinned deps, PQC provenance | ✅ |
| LLM04 | Data & Model Poisoning | Backdoor via training data | Validation pipeline, minimization, provider attestations | ✅ |
| LLM05 | Improper Output Handling | Downstream API manipulation | Least privilege (LLM cannot call critical DB without human) | ✅ |
| LLM06 | Excessive Agency | Agent over-permission | IAM least-privilege `infrastructure/iam/`, user-context execution only | ✅ |
| LLM07 | System Prompt Leakage | Exfiltrate prompts/secrets | No secrets in prompts, assume discoverable, verbose error suppression | ✅ |
| LLM08 | Vector & Embedding Weaknesses | Poisoned RAG as persistent injection | Vector DB ACL, ingestion sanitization, retrieval authz | ✅ |
| LLM09 | Misinformation | Authoritative hallucinations | Grounding verifier, fact-check, UI warning `src/generation/verifier.py` | ✅ |
| LLM10 | Unrestricted Resource Consumption | DoS / Denial of Wallet | Rate limits, context window cap, per-session budget, token monitoring | ✅ |

## 3. MITRE ATLAS Mapping (selected)

| Tactic | Technique | Defense |
|--------|-----------|---------|
| Initial Access | Poisoned model (AML.T0000) | AIBOM + provider attestation |
| Execution | Indirect prompt injection | Input segregation |
| Defense Evasion | Prompt obfuscation | Injection detection (runtime) |
| Exfiltration | Tool exfiltration via agent | Tool allowlist + audit log |

## 4. SAIF Alignment

Machine-readable posture: `security/saif/{components,risks,controls}.yaml`
Policy-as-code: `security/saif/policy.rego` (OPA) enforces during CI.

## 5. Assumptions & Residual Risks

- Prompts are discoverable — no security via obscurity.
- Provider model is trusted but verified via attestation; residual risk accepted with monitoring.
- Vector DB ACL is source-of-truth; misconfigured ACL → high severity.

## 6. Review Log

| Date | Reviewer | Outcome |
|------|----------|---------|
| 2026-08-30 | Security Arch | Initial model approved |

## 7. Red-Team Log

See `docs/security/red-team-log.md` (add after Week 9 exercises).
