# Design Document — Enterprise AI Application

> **Status:** Draft | **Author:** [Architect] | **Version:** 0.1.0 | **Date:** 2026-08-30
> **Reviewers:** SRE, Security, Legal, Product | **Decision:** _Pending Design Review (Week 4)_

## 1. Summary & Goals

| Field | Detail |
|-------|--------|
| **Problem** | [1–2 sentences: business problem, e.g., internal knowledge assistant reducing support ticket resolution time] |
| **Users** | [Primary personas, scale: e.g., 5k internal employees, 10k QPS peak] |
| **Success Metrics** | Accuracy ≥ X% on golden set, p95 latency < 800ms, hallucination rate < 2%, cost/token < $Y |
| **Non-Goals** | [Explicitly out of scope for 3-month window] |

## 2. System Context

```
[User UI] → [API Gateway + Auth] → [Orchestrator Service]
                                    ├→ [Retrieval Service] → [Vector DB (pgvector / Pinecone)] → [Embedding Model]
                                    ├→ [Reranker]
                                    ├→ [LLM Generation Service] → [Foundation Model: hosted / open-source]
                                    ├→ [Tool/API Integrations]
                                    └→ [Structured Logger → SIEM / Audit Store]
```

### Component Responsibilities (SOLID)

| Component | Path | Responsibility |
|-----------|------|----------------|
| Orchestrator | `src/orchestrator/` | Query expansion, routing, prompt assembly, fallback handling |
| Retrieval | `src/retrieval/` | Ingestion, chunking, embedding, hybrid search, reranking |
| Generation | `src/generation/` | Prompt templates, generation, output parsing/validation |
| API | `src/api/` | Auth, rate limiting, Article 50 markers, streaming |

## 3. RAG & Agent Flow

1. **Query Expansion** — [technique: HyDE / multi-query / none]
2. **Retrieval** — top-k=__, hybrid (dense + BM25), filters by ACL
3. **Reranking** — [cross-encoder / Cohere rerank / LLM reranker]
4. **Generation** — prompt template `generation/prompts/v1.yaml`, JSON mode enforced, citations required
5. **Verification** — post-generation fact-check vs retrieved context; fallback if grounding score < threshold

Sequence diagram:

```
User → API: query + auth token
API → Orchestrator: enriched request
Orchestrator → Retrieval: expanded queries
Retrieval → VectorDB: vector search (k=20)
Retrieval → Reranker: rerank → top 5
Orchestrator → Generation: prompt(context, query)
Generation → LLM: completion
Generation → Verifier: grounding check
Orchestrator → API: answer + citations + confidence
API → User: streamed response + Article 50 marker
```

## 4. Data Architecture

- **Sources:** [list: Confluence, SharePoint, DB, etc.]
- **Ingestion:** batch + CDC, chunk size 512 tokens, overlap 64, lineage logged per chunk
- **Vector DB:** [choice + justification: pgvector vs Pinecone vs Qdrant, cost, latency]
- **Embedding:** [model: e.g., text-embedding-3-large / bge-large], dim=__, version pinned
- **Retention & Minimization:** [policy]

## 5. Alternatives & Futures Considered

| Option | Pros | Cons | Decision |
|--------|------|------|----------|
| Hosted LLM API (GPT-4o / Claude) | Fast to prod, best quality | Data residency, cost | _Selected for v1_ |
| Self-hosted open-source (Llama 3, Mistral) | Data control, cost at scale | Ops overhead, quality gap | Deferred to v2 evaluation |
| Vector DB: Pinecone vs pgvector | Managed vs control |  | _pgvector for residency_ |

## 6. Non-Functional Requirements

- **Scale:** QPS __, TPS __, context window ≤ __ tokens
- **Availability:** 99.9%, RTO/RPO defined in ORR
- **Latency Budget:** retrieval 200ms, rerank 100ms, generation 500ms
- **Cost Budget:** $/1k tokens, per-session cap
- **Security:** SAIF alignment, OWASP mitigations (see `docs/security/threat-model.md`)

## 7. Risks & Open Questions

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| Hallucination in compliance domain | Medium | High | Grounding eval + verifier + UI warning |
| Vector DB poison / prompt injection via docs | Medium | High | Ingestion sanitization + access controls (LLM08) |

**Open Questions:**
- [ ] PQC signature scheme: Dilithium vs Falcon?
- [ ] Human-in-the-loop threshold for high-risk actions?

## 8. Rollout Plan

- Week 5–8: staging with toy + golden evals gating
- Week 9–10: red-team + canary 5% → 50%
- Week 12: GA after ORR

## Appendix — References

- AIBOM: `aibom.yaml`
- Inventory: `ai-system-inventory.yaml`
- Threat Model: `../security/threat-model.md`
- ORR: `../operations/orr-checklist.md`
