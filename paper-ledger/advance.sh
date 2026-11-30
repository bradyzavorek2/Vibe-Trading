#!/usr/bin/env bash
# Usage: paper-ledger/advance.sh YYYY-MM-DD [orders.json]   (orders default: [] = valuation only)
set -euo pipefail
cd "$(dirname "$0")/.."
export VIBE_TRADING_HOME="$PWD/paper-ledger/runtime"
[ -x .venv/bin/vibe-trading ] || { python3 -m venv .venv && .venv/bin/pip install -q -e .; }
ID=4ff1f22f9a5c4369bc62ef90903290d4
ORDERS="${2:-}"; if [ -z "$ORDERS" ]; then ORDERS=$(mktemp); echo '[]' > "$ORDERS"; fi
REV=$(.venv/bin/vibe-trading paper show "$ID" | python3 -c 'import json,sys;print(json.load(sys.stdin)["revision"])')
.venv/bin/vibe-trading paper advance "$ID" --revision "$REV" --to-date "$1" --orders "$ORDERS"
