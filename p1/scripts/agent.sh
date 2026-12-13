#!/bin/bash
set -euo pipefail

SERVER_IP="192.168.56.110"
TOKEN_FILE="/tmp/node-token"
CONFIG_FILE="/tmp/k3s-config.yaml"

K3S_TOKEN="$(cat "$TOKEN_FILE")"

install -d -m 755 /etc/rancher/k3s
install -m 600 "$CONFIG_FILE" /etc/rancher/k3s/config.yaml

until curl -kfsS "https://${SERVER_IP}:6443/ping" >/dev/null; do
  echo "Waiting for K3s server..."
  sleep 5
done

curl -sfL https://get.k3s.io | \
  env K3S_URL="https://${SERVER_IP}:6443" \
  K3S_TOKEN="$K3S_TOKEN" \
  INSTALL_K3S_EXEC="agent --config /etc/rancher/k3s/config.yaml" \
  sh -
