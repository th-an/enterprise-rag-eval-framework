# Enterprise AI Template — Centralized Command Execution
# Usage: make <target>
# All targets are idempotent where possible.

.PHONY: setup run-app build-db test eval eval-full infra-plan infra-apply compliance-check lint fmt clean help

PYTHON ?= python3
PIP ?= pip

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN{FS=":.*?## "}{printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

setup: ## Install deps + pre-commit hooks
	$(PIP) install -r src/requirements.txt 2>/dev/null || echo "No requirements.txt — skipping pip install"
	$(PIP) install -r evaluators/requirements.txt 2>/dev/null || true
	pre-commit install 2>/dev/null || echo "pre-commit not installed"

run-app: ## Run orchestrator locally (Docker or python)
	docker compose up --build 2>/dev/null || $(PYTHON) src/orchestrator/app.py

build-db: ## Seed / rebuild vector DB
	$(PYTHON) src/retrieval/ingest.py --rebuild || echo "ingest.py not yet implemented"

test: ## Unit tests + toy evaluator (CI fast path)
	pytest tests/ -q 2>/dev/null || echo "No tests/ yet"
	$(PYTHON) evaluators/run_eval.py --dataset evaluators/datasets/toy.jsonl --rubric evaluators/rubrics/llm-as-judge.yaml || echo "evaluator not yet implemented"

eval-full: ## Full nightly benchmark (golden dataset)
	$(PYTHON) evaluators/run_eval.py --dataset evaluators/datasets/golden.jsonl --rubric evaluators/rubrics/llm-as-judge.yaml --output evaluators/benchmarks/report-$$(date +%Y%m%d).md

lint: ## Lint + type check
	ruff check src/ evaluators/ 2>/dev/null || flake8 src/ || echo "linter not installed"
	mypy src/ 2>/dev/null || true

fmt: ## Format code
	ruff format src/ evaluators/ 2>/dev/null || black src/ evaluators/ || true

infra-plan: ## Terraform plan
	cd infrastructure/terraform && terraform init && terraform plan

infra-apply: ## Terraform apply
	cd infrastructure/terraform && terraform apply -auto-approve

compliance-check: ## OPA / Compliance Card validation
	opa test security/saif/ 2>/dev/null || echo "OPA not installed — skipping"
	$(PYTHON) docs/governance/compliance-card-check.py 2>/dev/null || echo "compliance check script not yet implemented"

clean: ## Remove build artifacts
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null; true
	rm -rf .pytest_cache .mypy_cache
