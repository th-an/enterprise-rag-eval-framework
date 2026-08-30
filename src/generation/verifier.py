"""Grounding verifier — LLM09 mitigation."""
# LLM-as-a-judge: does answer cite and stay within retrieved context?

def verify_grounding(answer: str, contexts: list) -> float:
    # Stub: call LLM-as-judge or NLI model; return 0.0–1.0
    # Real: use evaluators/rubrics/llm-as-judge.yaml rubric
    return 0.92
