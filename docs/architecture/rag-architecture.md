# RAG & Agent Architecture — Detailed Flow

## Logical Flow

```
Ingestion                        Query Time
────────                         ──────────
Source Docs → Chunker (512/64) → Embedder → Vector DB
              ↓ metadata + lineage         ↑
              ACL tags, pqc hash          │
                                          │
User Query → Query Expansion (multi-query 3x) → Hybrid Search (dense + BM25)
                                              → Reranker (cross-encoder) → Top-5
                                              → Prompt Assembly (template v1)
                                              → LLM Generation (JSON + citations)
                                              → Grounding Verifier (LLM-as-judge)
                                              → Fallback if score < 0.7
```

## Chunking Strategy

| Param | Value | Rationale |
|-------|-------|-----------|
| Chunk size | 512 tokens | Balances recall vs context window |
| Overlap | 64 | Preserves cross-chunk context |
| Metadata | source_uri, acl, hash, timestamp | Provenance + access control |

## Retrieval & Reranking

- **Hybrid:** dense cosine (pgvector HNSW) + BM25, reciprocal rank fusion
- **Filters:** ACL enforced at DB level (LLM08 mitigation)
- **Reranker:** `cross-encoder/ms-marco-MiniLM-L-6-v2` or Cohere `rerank-english-v3.0`
- **Top-k:** retrieve 20 → rerank → return 5

## Prompt Engineering (src/generation/prompts/rag-v1.yaml)

```yaml
system: |
  You are an enterprise knowledge assistant. Answer ONLY from provided context.
  Cite sources as [1], [2]. If context insufficient, say "I don't have enough information."
  Output JSON: { "answer": str, "citations": [str], "confidence": float }
user: |
  Context:
  {context}
  Question: {query}
```

- Guardrails: system prompt sanitized, no secrets, injection markers stripped
- Output validation: JSON schema check; on failure → deterministic fallback

## Fallback Logic

- Unparseable JSON → retry once → fallback to rule-based template
- Grounding score < 0.7 → add warning + suggest human escalation
- LLM latency > 2s → timeout → cached / deterministic response
- Vector DB outage → serve stale cache + alert

## Evaluation Hooks

- Every prompt template version is evaluated against `evaluators/datasets/golden.jsonl`
- Grounding, tone, JSON validity scored via `evaluators/rubrics/llm-as-judge.yaml`
