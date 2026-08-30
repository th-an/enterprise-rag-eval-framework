"""Structured logging — EU AI Act Art 12: one immutable event per AI decision."""
import json, time, logging

logger = logging.getLogger("ai_decisions")

def log_decision(request_id: str, inp: str, out: dict | str, score: float | None = None, **kwargs):
    event = {
        "request_id": request_id,
        "input": inp[:2000],
        "output": out,
        "timestamp": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "model_version": "gpt-4o:2026-05-13",
        "grounding_score": score,
        **kwargs,
    }
    logger.info(json.dumps(event))  # ship to CloudWatch + S3 (immutable)
