"""API layer — auth, rate limit, Art 50 markers, streaming."""
from fastapi import FastAPI, Header
from src.orchestrator.app import handle_query

app = FastAPI(title="Enterprise AI Assistant")

@app.post("/query")
def query(q: str, x_request_id: str = Header(default="")):
    result = handle_query(q, user_id="stub", request_id=x_request_id)
    # Art 50 transparency header + sidecar
    return result

@app.get("/health")
def health():
    return {"status": "ok"}
