# Phase 1 Checklist — Week-by-Week

## Week 1 — Framing

- [ ] Problem statement + personas + success metrics defined
- [ ] Stakeholder map (SRE, Security, Legal, Product, Data Eng)
- [ ] Risk register created (`phases/01-.../risk-register.md` — create if needed)
- [ ] Design Doc outline started
- [ ] Repo created from this template, `make setup` verified

## Week 2 — Architecture

- [ ] Design Doc: system context, RAG flow, component responsibilities
- [ ] Alternatives & futures considered documented (hosted vs self-hosted, vector DB)
- [ ] AI System Inventory drafted and reviewed
- [ ] AIBOM drafted, components pinned, hashes added
- [ ] PQC key generated, AIBOM signed (Dilithium/Falcon)
- [ ] ADR 001 (model selection) decided

## Week 3 — Scaffolding & CI

- [ ] `src/` SOLID modules scaffolded (orchestrator, retrieval, generation, api, common)
- [ ] `.devcontainer/` verified on fresh clone
- [ ] `Makefile` targets: `setup`, `run-app`, `test`, `build-db` working
- [ ] `infrastructure/terraform/` skeleton (VPC, Vector DB, IAM)
- [ ] `.github/workflows/ci.yml` — lint, test, toy eval, OPA, compliance check green
- [ ] Pre-commit hooks installed

## Week 4 — Data & Threat + Gate

- [ ] Data Card: overview, provenance, sensitive attributes, intended use — filled with data owner
- [ ] Threat model skeleton: OWASP Top 10 rows drafted, SAIF components.yaml
- [ ] Design Review meeting held, sign-offs captured in `README.md`
- [ ] All Phase 1 artifacts merged to `main`
