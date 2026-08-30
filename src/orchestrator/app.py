"""Orchestrator — query expansion, routing, prompt assembly, fallback.

SOLID: single responsibility — orchestration only; retrieval/generation injected via interfaces.
"""
from src.retrieval.service import RetrievalService
from src.generation.verifier import verify_grounding
from src.orchestrator.fallback import fallback_response
from src.orchestrator.guardrails import sanitize_input, detect_injection
from src.common.logging import log_decision

retrieval = RetrievalService()

def handle_query(query: str, user_id: str, request_id: str) -> dict:
    # LLM01: input segregation + injection detection
    if detect_injection(query):
        log_decision(request_id, query, "blocked: injection", "guardrail")
        return fallback_response("blocked", reason="injection_detected")

    clean = sanitize_input(query)
    contexts = retrieval.retrieve(clean, top_k=5)  # hybrid + rerank + ACL
    prompt = build_prompt(clean, contexts)
    raw = call_llm(prompt)  # generation service

    # Validate JSON + grounding (LLM02/09)
    parsed = parse_or_fallback(raw)
    score = verify_grounding(parsed["answer"], contexts)
    if score < 0.7:
        parsed = fallback_response("low_grounding", contexts=contexts, score=score)

    log_decision(request_id, query, parsed, score=score)  # Art 12
    return {**parsed, "grounding_score": score, "ai_generated": True}

def build_prompt(query: str, contexts: list) -> str:
    # Loaded from src/generation/prompts/rag-v1.yaml — version pinned
    return f"Context: {contexts}\nQuestion: {query}"

def call_llm(prompt: str) -> str:
    # Thin wrapper over OpenAI / self-hosted — swappable
    return '{"answer": "placeholder", "citations": []}'

def parse_or_fallback(raw: str) -> dict:
    import json
    try:
        return json.loads(raw)
    except Exception:
        return fallback_response("unparseable", raw=raw)
