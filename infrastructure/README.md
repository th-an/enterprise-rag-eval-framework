# Infrastructure — IaC for Repeatable Deployments

- **Terraform:** `terraform/` — VPC, Vector DB (pgvector on RDS / Aurora), IAM, logging, observability
- **Kubernetes:** `kubernetes/` — deployments, service monitors, OPA policies
- **IAM:** `iam/` — least-privilege policies (Art 15, LLM06)

Principles:
- Least privilege everywhere (no wildcard `*` actions — enforced by OPA `security/saif/policy.rego`)
- Immutable logging store for Art 12 (S3 with Object Lock)
- Vector DB ACL at row level (LLM08)
- Cost budgets + rate limits in API gateway

Apply: `make infra-plan` / `make infra-apply`
