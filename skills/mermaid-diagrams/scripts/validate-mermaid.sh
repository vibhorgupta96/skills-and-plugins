#!/usr/bin/env bash
# Adapted from magnus919/agent-skills; render with the installed Mermaid CLI.
set -euo pipefail

if [[ $# -ne 1 || ! -f "$1" ]]; then
  echo "Usage: $0 path/to/diagram.mmd" >&2
  exit 2
fi

if ! command -v mmdc >/dev/null 2>&1; then
  echo "Mermaid CLI (mmdc) is required to validate a diagram." >&2
  exit 2
fi

input=$1
if [[ $input != /* ]]; then
  input="$PWD/$input"
fi
scratch=$(mktemp -d "${TMPDIR:-/tmp}/mermaid-validation.XXXXXXXX")
trap 'rm -f -- "$scratch/diagram.svg"; rmdir -- "$scratch"' EXIT
mmdc -i "$input" -o "$scratch/diagram.svg" --quiet
test -s "$scratch/diagram.svg"
echo "Mermaid diagram rendered successfully."
