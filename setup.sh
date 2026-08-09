#!/usr/bin/env bash
set -euo pipefail
echo "[INFO] Verifying kubectl CLI installation..."
if ! command -v kubectl &>/dev/null; then
    echo "kubectl CLI not detected. Install via: curl -LO 'https://dl.k8s.io/release/stable.txt'"
else
    echo "kubectl version: $(kubectl version --client --short 2>/dev/null || kubectl version --client)"
fi
