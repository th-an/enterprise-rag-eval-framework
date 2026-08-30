# src/ — Application Code (SOLID, Modular)

| Module | Responsibility | Key Files |
|--------|---------------|-----------|
| `orchestrator/` | Query expansion, routing, prompt assembly, fallback | `app.py`, `guardrails.py`, `fallback.py` |
| `retrieval/` | Ingestion, chunking, embedding, hybrid search, rerank | `ingest.py`, `service.py` |
| `generation/` | Prompt templates, generation, verification | `prompts/rag-v1.yaml`, `verifier.py` |
| `api/` | Auth, rate limit, Art 50 markers, streaming | `main.py`, `middleware.py` |
| `common/` | Logging (Art 12), sanitization, config, PII redactor | `logging.py`, `sanitize.py`, `pii_redactor.py` |

Principles: Single Responsibility per module; open to extension (swap model/embedder/vector DB) closed to modification; dependency inversion via interfaces.
