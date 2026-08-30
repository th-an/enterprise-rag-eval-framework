"""Fallback — deterministic behavior when LLM fails (Art 15)."""

def fallback_response(reason: str, **kwargs) -> dict:
    messages = {
        "unparseable": "The system encountered a formatting issue. Please rephrase or contact support.",
        "low_grounding": "I don't have enough verified information to answer that. Please consult an authoritative source or escalate to a human.",
        "blocked": "Your request was flagged by safety controls and cannot be processed.",
        "timeout": "The system is experiencing high load. Please retry shortly.",
    }
    return {
        "answer": messages.get(reason, "Unable to process request."),
        "citations": [],
        "confidence": 0.0,
        "fallback": True,
        "fallback_reason": reason,
        **kwargs,
    }
