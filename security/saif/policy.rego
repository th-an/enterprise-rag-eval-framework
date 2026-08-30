package saif

# SAIF Policy-as-Code (OPA)
# Deny deployment if high-severity risks lack controls or PQC missing.

deny[msg] {
  input.aibom.pqc_signature == ""
  msg := "AIBOM PQC signature required for high-risk systems"
}

deny[msg] {
  input.compliance.articles["15_robustness_security"].status != "pass"
  msg := "Art 15 robustness not satisfied"
}

deny[msg] {
  input.orc_config.max_context_tokens > 8192
  msg := "Context window exceeds budgeted 8192 tokens (LLM10)"
}

deny[msg] {
  input.iam.policy.Statement[_].Effect == "Allow"
  input.iam.policy.Statement[_].Action[_] == "*"
  msg := "Least privilege violation: wildcard action not allowed"
}
