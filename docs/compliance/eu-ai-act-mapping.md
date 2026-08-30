# EU AI Act — Engineering Deliverable Mapping (Articles 9–15, 50)

> Each row must have a verifiable artifact in the repository. Auditors check these paths.

| Article | Required Deliverable | Implementation in Repo | CI / Runtime Enforcement |
|---------|---------------------|------------------------|--------------------------|
| **Art 9** Risk Management | Iterative risk management + adversarial test suites | `docs/security/threat-model.md`, `evaluators/rubrics/adversarial.yaml` | CI runs adversarial inputs; drift tracked in dashboards |
| **Art 10** Data Governance | Relevant, representative, error-free datasets + lineage | `docs/governance/data-card.md`, `docs/architecture/aibom.yaml`, DVC lineage | Bias scan in ingestion pipeline; AIBOM PQC-verified |
| **Art 11 & Annex IV** Technical Doc | Architecture, design choices, validation logic, metrics | `docs/architecture/design-doc.md`, Model/System Cards, `evaluators/benchmarks/` | Docs versioned with code; PR requires doc update |
| **Art 12** Record-Keeping | Immutable structured log per decision | `src/common/logging.py` → `s3://enterprise-audit/ai-decisions/`, `infrastructure/terraform/logging.tf` | One event per AI decision (input, output, ts, model version) |
| **Art 14** Human Oversight | Human-in-the-loop controls, confidence surfacing | `src/api/`, `docs/governance/system-card.md` §8, UI confidence badge | Async pause until authorized release for high-risk |
| **Art 15** Robustness & Security | Redundant fallbacks, prompt injection defense | `src/orchestrator/fallback.py`, `docs/security/owasp-llm-top10-checklist.md` | Fallback on unparseable/timeout; rate limits; DoW budgets |
| **Art 50** Transparency | Disclose AI interaction (markers, watermarks) | `docs/compliance/article-50-transparency.md`, UI header, JSON sidecar | Every response includes marker |

## Notes

- Technical documentation is **not** a legal memo — it is code-adjacent artifacts that must not drift from production.
- Compliance Cards (`docs/governance/compliance-card.json`) enable automated `opa eval` to predict compliance.
- High-risk systems require all above before CE marking / deployment.
