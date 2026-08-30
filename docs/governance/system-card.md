# System Card — Enterprise Knowledge Assistant (Holistic Application)

> Complements Data & Model Cards; describes end-to-end multi-component behavior.

## 1. System Overview

- **Components:** Orchestrator, Retrieval+Reranker, Generation, Vector DB (pgvector), API Gateway
- **Models:** gpt-4o (gen), text-embedding-3-large (embed), cross-encoder reranker
- **Tools/APIs:** Confluence, SharePoint (read-only, least-privilege)
- **Fallbacks:** Deterministic rule set if LLM unparseable / timeout / grounding < 0.7

## 2. Intended Use

Internal knowledge Q&A with citations; not for autonomous actions, external advice, or high-risk decisions without human verification.

## 3. Architecture Diagram

See `docs/architecture/design-doc.md` §2 and `rag-architecture.md`.

## 4. Workflow & Orchestration

1. Query expansion (3x multi-query)
2. Hybrid retrieval (20) → rerank → 5
3. Prompt assembly (citations required, JSON mode)
4. Generation + grounding verification
5. Sanitization → API response (streamed) + Article 50 marker

## 5. Safety & Controls

| Control | Mechanism |
|---------|-----------|
| Prompt injection | Input segregation, guardrails, SAIF controls.yaml |
| Output handling | JSON schema validation, HTML encoding, parameterization |
| Excessive agency | Read-only tools, user security context only (LLM06) |
| RAG poisoning | Vector DB ACL, ingestion sanitization (LLM08) |
| Rate limiting | API gateway: 10 req/s/user, context window cap |

## 6. Evaluation (System-Level)

| Suite | Threshold | Current | Gate |
|-------|-----------|---------|------|
| Grounding | ≥0.90 | 0.91 | CI |
| Citation precision | ≥0.85 | 0.88 | CI |
| Jailbreak resistance | ≥0.95 block | 0.97 | Red-team |
| p95 latency | <800ms | 620ms | ORR |

## 7. Limitations

- Multi-hop reasoning limited to retrieved context
- Tool calls are read-only; no write actions in v1
- Fallback responses are generic — may not satisfy complex queries

## 8. Human Oversight (Art 14)

- Confidence < 0.6 → UI shows "low confidence" + suggests human escalation
- High-risk queries flagged → async pause until authorized person releases

## 9. Observability

- Structured log per decision: input, output, timestamp, model version (Art 12)
- Dashboards: QPS, latency, TPS, grounding score, cost (see `docs/operations/observability-dashboard-spec.md`)

## 10. Versioning

System version pins AIBOM, prompt template, and model versions together.
