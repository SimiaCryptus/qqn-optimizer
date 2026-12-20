#!/usr/bin/env bash
set -euo pipefail

export AWS_PAGER=""
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

DRY_RUN=0
for arg in "$@"; do
  case "$arg" in
    --no-recurse) ;; # leaf repo; accepted for uniform invocation
    --dry-run) DRY_RUN=1 ;;
    -h|--help)
      echo "Usage: ./deploy.sh [--no-recurse] [--dry-run]"
      exit 0
      ;;
    *)
      echo "Unknown argument: $arg" >&2
      exit 2
      ;;
  esac
done

./fixup.sh --no-recurse
cargo build --release

if [[ "$DRY_RUN" -eq 1 ]]; then
  echo "[dry-run] No public site deployment target for qqn-optimizer; skipping."
  exit 0
fi

echo "No public site deployment target for qqn-optimizer; skipping."
