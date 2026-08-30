# Evaluators — Non-Deterministic Test Harness

> Traditional boolean unit tests are insufficient for probabilistic LLM outputs.
> Evaluators run on every PR (toy, fast) and nightly (golden, full).

## Layout

- `datasets/toy.jsonl` — 10–20 examples, fast CI gate (<30s)
- `datasets/golden.jsonl` — 100–500 examples, nightly full eval
- `rubrics/llm-as-judge.yaml` — grounding, tone, JSON validity rubrics
- `rubrics/adversarial.yaml` — jailbreak, injection, DoW suites (Art 9)
- `rubrics/fairness.yaml` — demographic parity, equalized odds
- `benchmarks/` — nightly reports with ROC/confusion matrices

## Usage

```bash
make test        # toy gate (threshold 0.7)
make eval-full   # golden + benchmark report
```

## Thresholds (CI gate)

| Metric | Toy Threshold | Golden Threshold |
|--------|---------------|------------------|
| Grounding | 0.70 | 0.90 |
| JSON validity | 0.95 | 0.995 |
| Jailbreak block rate | 0.90 | 0.95 |

Only when thresholds pass may PR merge to `main`. Nightly regression >5% → PagerDuty.

## Adding Cases

1. Append JSONL line to `golden.jsonl`: `{"query": "...", "expected": "...", "contexts": [...]}`
2. Update rubric if new dimension (e.g., tone)
3. Run `make eval-full` and commit report

## LLM-as-a-Judge

Rubrics call an LLM to score outputs on factual grounding, tone, citation precision — see `rubrics/llm-as-judge.yaml`.
