"""Ingestion — chunk, validate, hash, sanitize, embed, upsert with lineage."""
# Steps: fetch → html→md → PII scrub → chunk 512/64 → hash → sanitize injection markers → embed → upsert pgvector
# Lineage: per-chunk hash logged, manifest PQC-signed in AIBOM
if __name__ == "__main__":
    print("ingest: placeholder — implement per docs/architecture/rag-architecture.md")
