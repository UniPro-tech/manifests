#!/usr/bin/env bash
#MISE description="checkに用いるCRDsスキーマを配置"

set -euo pipefail

mkdir -p .crd
cd .crd

# renovate:github-url
curl -O https://raw.githubusercontent.com/yannh/kubeconform/v0.8.0/scripts/openapi2jsonschema.py
export FILENAME_FORMAT='{fullgroup}-{kind}-{version}'

# renovate:github-url
uv run openapi2jsonschema.py https://github.com/fluxcd/flux2/releases/download/v2.10.2/install.yaml

# renovate:github-url
uv run openapi2jsonschema.py https://github.com/cert-manager/cert-manager/releases/download/v1.22.0/cert-manager.yaml

# renovate:github-url
uv run openapi2jsonschema.py https://github.com/envoyproxy/gateway/releases/download/v1.5.9/install.yaml