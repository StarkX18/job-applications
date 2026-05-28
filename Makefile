.PHONY: install dev run

VENV    := .venv
PYTHON  := $(VENV)/bin/python
MCP     := $(VENV)/bin/mcp

# ─── Setup ────────────────────────────────────────────────────────────────────
install:
	@echo "→ Creating venv..."
	python3 -m venv $(VENV)
	@echo "→ Installing deps..."
	$(VENV)/bin/pip install -r requirements.txt
	@echo "✓ Done. Run 'make dev' to open the MCP inspector."

# ─── Development (MCP inspector in browser) ───────────────────────────────────
dev:
	$(MCP) dev server.py

# ─── Stdio mode (for Claude Desktop / direct integration) ─────────────────────
run:
	$(PYTHON) server.py
