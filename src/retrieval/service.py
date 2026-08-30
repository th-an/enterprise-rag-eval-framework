"""Retrieval service — hybrid search + rerank + ACL (LLM08)."""

class RetrievalService:
    def retrieve(self, query: str, top_k: int = 5) -> list:
        # 1. Hybrid: dense (pgvector HNSW) + BM25, RRF fusion
        # 2. ACL filter: WHERE acl @> user_groups
        # 3. Rerank via cross-encoder → top_k
        return []  # TODO: implement with pgvector + reranker
