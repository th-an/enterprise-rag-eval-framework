# Compliance Card — EU AI Act Interlock

> Machine-readable metadata enabling automated compliance checks (per Compliance Cards paper).
> This Markdown renders the card; canonical JSON at `docs/governance/compliance-card.json`.

## Project

| Field | Value |
|-------|-------|
| System | ai-assistant-v1 |
| Risk Tier | high |
| Owner | compliance@enterprise.com |
| Version | 1.0.0 |

## Article Coverage

| Article | Status | Evidence Path |
|---------|--------|---------------|
| Art 9 Risk Management | ✅ | `docs/security/threat-model.md`, CI adversarial suites |
| Art 10 Data Governance | ✅ | `docs/governance/data-card.md`, `aibom.yaml`, bias scans |
| Art 11 & Annex IV Tech Doc | ✅ | `docs/architecture/design-doc.md`, Model/System Cards |
| Art 12 Record-Keeping | ✅ | Structured logs `src/common/logging.py`, `s3://enterprise-audit/` |
| Art 14 Human Oversight | ✅ | `docs/governance/system-card.md` §8, UI confidence + async pause |
| Art 15 Robustness/Security | ✅ | Fallbacks `src/orchestrator/fallback.py`, OWASP mitigations |
| Art 50 Transparency | ✅ | `docs/compliance/article-50-transparency.md` |

## Automated Check

```bash
python docs/governance/compliance-card-check.py  # validates JSON vs thresholds
opa eval --data security/saif/ --input docs/governance/compliance-card.json "data.compliance.deny"
```

## JSON (canonical)

See `compliance-card.json` in this directory.
