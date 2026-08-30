"""Guardrails — LLM01 / LLM07 mitigations."""
import re

_INJECTION_PATTERNS = [
    r"ignore\s+previous\s+instructions",
    r"system\s*:",
    r"```.*prompt.*```",
]

def detect_injection(text: str) -> bool:
    lower = text.lower()
    return any(re.search(p, lower) for p in _INJECTION_PATTERNS)

def sanitize_input(text: str) -> str:
    # Strip control tokens, limit length (LLM10)
    text = text[:8192]
    return text.strip()
