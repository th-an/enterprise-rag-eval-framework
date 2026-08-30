# Model Card — Generation Model (GPT-4o / Self-Hosted Alternative)

> Standard per Mitchell et al. Includes fairness, limitations, and interactive evaluation.

## 1. Overview

| Field | Detail |
|-------|--------|
| **Model** | gpt-4o (provider: OpenAI) — *replace if self-hosted Llama 3* |
| **Version** | 2026-05-13 |
| **Owners** | ml-platform@enterprise.com |
| **Architecture** | Transformer decoder, ~1.8T MoE (provider undisclosed); embedding `text-embedding-3-large` |
| **AIBOM** | `docs/architecture/aibom.yaml#foundation-model` |

## 2. Intended Use & Deployment Context

- **Intended:** RAG-grounded Q&A over internal KB; JSON output with citations; internal users only
- **Out-of-scope:** Autonomous decision-making, external customer advice, code execution, high-risk (medical/legal) without human review
- **Context:** Orchestrator calls LLM with top-5 retrieved chunks; output sanitized before downstream use

## 3. Training & Data

- Foundation model: provider pre-trained (data undisclosed); no enterprise fine-tune in v1
- Grounding data: `internal-kb-snapshot` (see Data Card)

## 4. Evaluation & Metrics

| Benchmark | Metric | Score | Dataset |
|-----------|--------|-------|---------|
| Golden QA (500 Q) | Grounding accuracy | 0.91 | `evaluators/datasets/golden.jsonl` |
| Golden QA | Citation precision | 0.88 | golden |
| Hallucination | Rate | 0.018 | red-team eval |
| Latency | p95 | 620ms | staging |
| JSON validity | % parseable | 0.995 | golden |

**Curves:** ROC / confusion matrix in `evaluators/benchmarks/report-*.md`

### Fairness Measurements

> Tested across sensitive attributes identified in Data Card.

| Group | Demographic Parity Diff | Equalized Odds Diff | Notes |
|-------|------------------------|---------------------|-------|
| Eng vs Non-eng queries | 0.02 | 0.015 | Within threshold (<0.05) |
| EN vs non-EN source docs | 0.04 | 0.03 | Monitor — retrieval bias |

Method: stratified golden set + `evaluators/rubrics/fairness.yaml`

## 5. Limitations, Failure Modes, Hallucinations

- May hallucinate when context insufficient despite instruction to abstain — **mitigation:** grounding verifier + UI warning
- Sensitive to prompt injection via retrieved docs — **mitigation:** input segregation (OWASP LLM01)
- Long context (>8k tokens) degrades citation precision
- Knowledge cutoff = provider cutoff; not updated with real-time data

## 6. Ethical Considerations

- No personal data in prompt without runtime redaction
- Human-in-the-loop for actions classified high-risk (Art 14)
- Article 50 marker shown to users

## 7. Interactive Card

> Host interactive version: `docs/governance/model-card-interactive.html` (adjust inputs → see confidence)
> Or run: `streamlit run docs/governance/interactive_model_card.py`

## 8. Version History

| Version | Date | Change |
|---------|------|--------|
| 0.1.0 | 2026-08-30 | Initial draft |

## References

- System Card: `system-card.md`
- Evaluators: `evaluators/`
