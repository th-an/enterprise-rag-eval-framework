"""Middleware — rate limit (LLM10), Art 50 header, PII redaction."""
from src.common.pii_redactor import redact_pii

# Rate limit: 10 req/s/user, context window 8192, per-session budget — enforced via redis/API gateway
# Art 50: add header X-AI-Generated: true to all /query responses
