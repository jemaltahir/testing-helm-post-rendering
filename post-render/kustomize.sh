#!/usr/bin/env bash
set -eu
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# Save Helm-rendered YAML to base.yaml
cat > base.yaml

# Build final manifests
if command -v oc >/dev/null 2>&1; then
  exec oc kustomize .
else
  exec kustomize build .
fi
