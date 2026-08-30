# Phase 2 Checklist — Week-by-Week

## Week 5 — Retrieval & Generation

- [ ] Ingestion: chunker, embedder, vector DB schema, CDC lineage
- [ ] Hybrid search (dense + BM25) + RRF implemented
- [ ] Reranker integrated, top-k tuned
- [ ] Prompt template `src/generation/prompts/rag-v1.yaml` versioned
- [ ] Grounding verifier (`src/generation/verifier.py`) scaffolded

## Week 6 — Orchestration & Evaluators

- [ ] Orchestrator: query expansion, routing, prompt assembly, streaming
- [ ] Golden dataset curated (≥100 QA pairs) `evaluators/datasets/golden.jsonl`
- [ ] Toy dataset (10–20) for CI fast path `evaluators/datasets/toy.jsonl`
- [ ] Rubrics: grounding, tone, JSON validity, fairness `evaluators/rubrics/`
- [ ] `evaluators/run_eval.py` integrated into CI (toy) and nightly (golden)
- [ ] Model Card + System Card drafts started

## Week 7 — Security & Compliance

- [ ] Input sanitization + guardrails `src/orchestrator/guardrails.py`
- [ ] Output sanitization `src/common/sanitize.py` at all sinks
- [ ] IAM least-privilege policies `infrastructure/iam/` — no wildcard allows
- [ ] SAIF `components/risks/controls.yaml` complete, OPA policy `policy.rego` passing
- [ ] Vector DB ACL enforced, ingestion sanitization for LLM08
- [ ] Compliance Card JSON + EU AI Act mapping `docs/compliance/eu-ai-act-mapping.md`
- [ ] Human oversight UI: confidence badge, async pause (Art 14)

## Week 8 — Observability & Gate

- [ ] Structured logging per decision `src/common/logging.py` → immutable store
- [ ] Dashboard spec `docs/operations/observability-dashboard-spec.md` implemented
- [ ] Fairness scan + bias metrics in Model Card — thresholds met
- [ ] Governance Board review held, sign-offs captured
