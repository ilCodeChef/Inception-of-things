#!/bin/bash
set -euo pipefail

K3S_VERSION="$(k3s --version | awk 'NR == 1 {print $3}')"
KUBECTL_VERSION="${K3S_VERSION%%+*}"

DOWNLOAD_URL="https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64"

curl -fsSL "${DOWNLOAD_URL}/kubectl" -o /tmp/kubectl
curl -fsSL "${DOWNLOAD_URL}/kubectl.sha256" -o /tmp/kubectl.sha256

echo "$(cat /tmp/kubectl.sha256)  /tmp/kubectl" | sha256sum -c -

install -m 755 /tmp/kubectl /usr/local/bin/kubectl

rm -f /tmp/kubectl /tmp/kubectl.sha256

kubectl version --client
