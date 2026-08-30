# Phase 1 — Foundation (Weeks 1–4)

> Theme: *Align, design, and establish the system of record.*
> Gate: **Design Review** (Week 4) — SRE, Security, Legal, Product sign-off.

## Objectives

- Lock architecture and trade-offs in Design Doc
- Create AI System Inventory + PQC-signed AIBOM
- Scaffold LLMOps repo (SOLID `src/`, `.devcontainer/`, `Makefile`, IaC skeleton)
- Stand up CI/CD with quality gates
- Draft Data Card + threat model skeleton

## Key Artifacts

| Artifact | Path | Owner |
|----------|------|-------|
| Design Doc | `docs/architecture/design-doc.md` | Architect |
| AIBOM (PQC) | `docs/architecture/aibom.yaml` | ML Eng + Sec |
| Inventory | `docs/architecture/ai-system-inventory.yaml` | ML Eng |
| Data Card draft | `docs/governance/data-card.md` | Data Eng |
| Threat model skeleton | `docs/security/threat-model.md` | Security |
| CI pipeline | `.github/workflows/ci.yml` | DevOps |

## Weekly Plan

See `checklist.md` and root `PROJECT_TIMELINE.md`.

## Exit Gate — Design Review Checklist

- [ ] Design Doc approved with "alternatives considered" section
- [ ] AIBOM created and PQC signature present
- [ ] Inventory registered in governance registry
- [ ] Repo scaffolding merged, CI green
- [ ] Risk register triaged, no unowned High risks
- [ ] Data Card draft reviewed by data owner

## Meeting Record (fill at gate)

- Date:
- Attendees:
- Decision: Approved / Conditional / Rejected
- Action items:
