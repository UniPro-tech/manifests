#!/usr/bin/env bash
#MISE description="Secret ファイルを sops で暗号化"
#MISE dir="{{cwd}}"

set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 filename" >&2
  exit 1
fi

input_path="$1"
output_path="${input_path%.*}.enc.yaml"

sops --encrypt --config "$MISE_PROJECT_ROOT/.sops.yaml" --output "${output_path}" "${input_path}"
rm "${input_path}"