#!/usr/bin/env bash
# Extra tools for the course: shellcheck (S4) and kind (S7).
set -euo pipefail
sudo apt-get update -y
sudo apt-get install -y shellcheck tree python3
curl -fsSLo /tmp/kind https://kind.sigs.k8s.io/dl/v0.33.0/kind-linux-amd64
sudo install /tmp/kind /usr/local/bin/kind
echo "Toolbox ready: $(kind version)"

