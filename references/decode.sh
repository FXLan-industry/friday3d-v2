#!/usr/bin/env bash
# Restaure les JPEG d'origine à partir des fichiers .b64
set -euo pipefail
cd "$(dirname "$0")"
for f in *.jpg.b64; do
  out="${f%.b64}"
  base64 -d "$f" > "$out"
  echo "écrit $out"
done
