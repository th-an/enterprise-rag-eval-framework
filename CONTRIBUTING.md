# Contributing — Enterprise AI Template

## Branching & PR Policy

- `main` is protected. All changes via PR.
- PR must pass CI: `lint` → `unit tests` → `toy evaluator` → `OPA policy` → `compliance card check`.
- PR description must link to Design Doc section or ADR if architecture changes.

## Documentation-as-Code

- Every code change that alters behavior must update the relevant Card / AIBOM / threat model in the same PR.
- If no Card needs update, state `No governance impact` in PR description with justification.

## Evaluators

- Do not merge if toy eval fails thresholds. Full golden eval runs nightly; regressions must be triaged within 24h.
- New features require at least one golden dataset entry and rubric update.

## Security

- No secrets in prompts, configs, or committed files. Use secret manager references.
- Treat LLM output as untrusted — sanitize at every downstream boundary.
