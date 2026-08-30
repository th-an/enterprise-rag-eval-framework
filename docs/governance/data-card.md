# Data Card — Internal Knowledge Base Snapshot

> Based on Google PAIR Data Cards Playbook. Fill concurrently with dataset creation — not post-hoc.

## 1. Dataset Overview

| Field | Detail |
|-------|--------|
| **Name** | `internal-kb-snapshot` v2026-08-15 |
| **Purpose** | Ground RAG assistant for internal enterprise knowledge (policies, runbooks, product docs) |
| **Size** | ~120k docs, ~45M tokens, 512-token chunks |
| **Representative Example** | `{"source": "confluence://.../incident-runbook", "chunk": "To mitigate DB failover...", "acl": "eng-all"}` |
| **Creation Intent** | Originally curated for internal search; repurposed for RAG grounding |

## 2. Provenance & Collection

| Aspect | Detail |
|--------|--------|
| **Sources** | Confluence (60%), SharePoint (25%), Postgres KB (15%) |
| **Collection Method** | API ingestion with CDC, daily snapshot `s3://enterprise-kb/snapshots/` |
| **Transformation** | HTML → Markdown, PII scrub (regex + Presidio), chunking 512/64, embedding `text-embedding-3-large` |
| **Sampling** | Full corpus minus `confidential` ACL docs; deduplicated by sha256 |
| **Validation** | Schema check, language detection, length filter, manual spot-check 1% |
| **Lineage** | Hash per chunk, AIBOM entry `aibom.yaml#dataset`, immutable log `s3://enterprise-kb/lineage/` |
| **Versioning** | DVC + sha256 manifest; PQC-signed manifest in AIBOM |

## 3. Sensitive Attributes

| Attribute | Present | Notes | Mitigation |
|-----------|---------|-------|------------|
| PII (names, emails) | Scrubbed | Presidio + regex, 0.3% residual in tests | Runtime redaction pre-LLM |
| Demographic data | No | — | — |
| Financial / Health | No | Excluded by source filter | — |
| ACL / Confidential | Tagged | `acl` field enforced at retrieval | Vector DB row-level security |

Bias considerations: corpus over-represents eng docs vs HR; monitor retrieval fairness.

## 4. Intended & Extended Use

| Use | Allowed |
|-----|---------|
| RAG grounding for internal Q&A | ✅ Intended |
| Fine-tuning foundation model | ⚠️ Requires re-review (data consent) |
| External customer-facing bot | ❌ Prohibited (consent + PII risk) |
| Training hiring / performance models | ❌ Prohibited |

> **Warning:** Do not use for high-stakes decisions (hiring, medical) — dataset not validated for those domains.

## 5. Maintenance

- **Update Cadence:** Daily CDC + weekly full snapshot
- **Retention:** 7 years (regulated audit)
- **Owner:** data-eng@enterprise.com
- **Review:** Quarterly bias scan via `evaluators/` + manual Data Card review

## References

- AIBOM: `docs/architecture/aibom.yaml`
- Inventory: `docs/architecture/ai-system-inventory.yaml`
- Ingestion code: `src/retrieval/ingest.py`
