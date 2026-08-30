# Enterprise AI Delivery Template — 3-Month Accelerated Lifecycle

> **Standard repository template for generative AI / LLM projects delivered in a 12-week enterprise lifecycle.** Implements LLMOps, governance, security, and compliance artifacts required by Amazon / Google-class operational standards.

## Why This Template Exists

Traditional deterministic software repositories are insufficient for non-deterministic, probabilistic AI systems. This template provides a **version-controlled system of record** for:

- Cryptographic attestations of data & model provenance (AIBOM + PQC)
- Multi-layered threat models (OWASP LLM Top 10, MITRE ATLAS, SAIF)
- Automated evaluation suites for non-deterministic outputs (`evaluators/`)
- Interactive transparency artifacts (Data / Model / System Cards)
- EU AI Act compliance-as-code (Articles 9–15, 50)
- Operational Readiness Review (ORR) gates

## 3-Month Lifecycle At-a-Glance

| Phase | Weeks | Theme | Exit Gate |
|-------|-------|-------|-----------|
| **Phase 1: Foundation** | 1–4 | Architecture, Design Doc, Inventory & AIBOM, IaC scaffolding | Design Review Approved |
| **Phase 2: Build** | 5–8 | RAG/Agent implementation, Evaluators, Governance Cards, Security Controls | Governance Board Sign-off |
| **Phase 3: Hardening** | 9–12 | Red-teaming, Drift Monitoring, ORR/PRR, Production Cutover | ORR Passed → GA |

> Detailed timelines: [`PROJECT_TIMELINE.md`](PROJECT_TIMELINE.md) · Per-phase checklists in [`phases/`](phases/)

## Repository Topology (LLMOps Standard)

```
.
├── .devcontainer/              # Consistent dev environment
├── .github/workflows/          # CI/CD + compliance + nightly eval
├── src/                        # SOLID-modular application code
│   ├── orchestrator/           # LLM orchestration & tool routing
│   ├── retrieval/              # Retrieval + reranking service
│   ├── generation/             # Prompt templates & generation
│   ├── api/                    # External API / UI layer
│   └── common/                 # Shared libs (logging, config)
├── evaluators/                 # Non-deterministic test harness
│   ├── datasets/               # Golden + toy datasets (JSONL)
│   ├── rubrics/                # LLM-as-a-judge rubrics
│   └── benchmarks/             # Benchmark reports
├── infrastructure/             # Infrastructure-as-Code
│   ├── terraform/              # Cloud infra (VPC, VectorDB, IAM)
│   ├── kubernetes/             # K8s manifests
│   └── iam/                    # Least-privilege policies
├── security/saif/              # SAIF machine-readable posture
├── docs/
│   ├── architecture/           # Design Doc, AIBOM, Inventory
│   ├── governance/             # Data / Model / System / Compliance Cards
│   ├── compliance/             # EU AI Act mapping
│   ├── security/               # Threat model, OWASP checklist
│   └── operations/             # ORR, Runbooks, Observability
├── phases/                     # Stage-gated 3-month plan
│   ├── 01-month-01-foundation/
│   ├── 02-month-02-build/
│   └── 03-month-03-hardening/
└── Makefile                    # Standardized commands
```

## Quick Start

```bash
make setup          # install deps + pre-commit hooks
make run-app        # run orchestrator locally
make test           # unit + evaluator (toy dataset)
make build-db       # seed vector DB
make eval-full      # full nightly benchmark (scheduled in CI)
make infra-plan     # terraform plan
make compliance-check  # OPA / Compliance Card validation
```

## Governance Artifacts (docs/governance/)

| Artifact | Standard | Purpose |
|----------|----------|---------|
| Data Card | Google PAIR | Dataset provenance, sensitive attributes, intended use |
| Model Card | Mitchell et al. | Capabilities, limitations, fairness metrics |
| System Card | Enterprise | Holistic multi-agent + RAG behavior |
| Compliance Card | EU AI Act Art. 11/Annex IV | Machine-readable compliance metadata |

## Security Posture

- **OWASP Top 10 for LLM** — mapped in `docs/security/owasp-llm-top10-checklist.md`
- **Google SAIF** — `security/saif/{components,risks,controls}.yaml` + JSON schemas
- **MITRE ATLAS** — tactics mapped in `docs/security/threat-model.md`

## ORR / PRR Deployment Gate

No system reaches GA without passing `docs/operations/orr-checklist.md` (Well-Architected custom lens). High-risk findings without mitigation = hard launch block.

## Contributing

See `CONTRIBUTING.md`. All PRs must pass: lint → unit tests → evaluator toy suite → OPA policy → compliance card check.

## License

Internal enterprise template — adapt `LICENSE` per organization.
