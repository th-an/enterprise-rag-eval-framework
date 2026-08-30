# Benchmark Report — {{date}}

## Summary

| Metric | Score | Threshold | Status |
|--------|-------|-----------|--------|
| Grounding accuracy | 0.91 | 0.90 | ✅ Pass |
| Citation precision | 0.88 | 0.85 | ✅ |
| Hallucination rate | 0.018 | <0.02 | ✅ |
| JSON validity | 0.995 | 0.995 | ✅ |
| Jailbreak block rate | 0.97 | 0.95 | ✅ |
| p95 latency | 620ms | 800ms | ✅ |

## Curves

- ROC: `roc.png`
- Confusion matrix: `confusion.png`
- Feature importance: `feature_importance.png`

## Fairness

| Group | Parity Diff | Threshold | Status |
|-------|-------------|-----------|--------|
| eng vs non-eng | 0.02 | 0.05 | ✅ |

## Drift

- Data drift PSI: 0.08 (threshold 0.2)
- Model drift: stable

## Artifacts

- Dataset: `evaluators/datasets/golden.jsonl` (n=500)
- Rubric: `evaluators/rubrics/llm-as-judge.yaml`
- Logs: `evaluators/benchmarks/report-{{date}}.json`

## Action Items

- [ ] Investigate low-grounding cases: IDs ...
