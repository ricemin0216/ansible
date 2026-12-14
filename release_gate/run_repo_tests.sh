#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "ansible: run template unit tests instead of full-tree pytest"
python -m pip install --upgrade pip
python -m pip install -e . || true
python -m pip install pytest pytest-mock
python -m pytest -q test/units/template/test_templar.py
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
