#!/usr/bin/env bash
# ==============================================================================
# 12-devops-kubernetes - Automated kubectl & minikube Setup
# ==============================================================================

set -euo pipefail

BOLD='\033[1m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BOLD}${BLUE}[INFO] Installing kubectl CLI...${NC}"

if command -v kubectl &>/dev/null; then
    echo -e "${GREEN}[SUCCESS] kubectl is already installed: $(kubectl version --client --short 2>/dev/null || kubectl version --client)${NC}"
    exit 0
fi

KUBECTL_VERSION=$(curl -L -s https://dl.k8s.io/release/stable.txt)
curl -LO -s "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm -f kubectl

echo -e "${GREEN}[SUCCESS] kubectl ${KUBECTL_VERSION} installed successfully.${NC}"
