#!/usr/bin/env python3
"""Validate compliance-card.json — fail if any article not pass."""
import json, pathlib, sys
p = pathlib.Path("docs/governance/compliance-card.json")
data = json.loads(p.read_text())
bad = [k for k, v in data["articles"].items() if v["status"] != "pass"]
if bad:
    print(f"Compliance FAIL: {bad}")
    sys.exit(1)
print("Compliance PASS")
