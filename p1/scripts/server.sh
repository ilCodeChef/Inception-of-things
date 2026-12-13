#!/bin/bash
set -euo pipefail

TOKEN_FILE="/tmp/node-token"
CONFIG_FILE="/tmp/k3s-config.yaml"

K3S_TOKEN="$(cat "$TOKEN_FILE")"

install -d -m 755 /etc/rancher/k3s
install -m 600 "$CONFIG_FILE" /etc/rancher/k3s/config.yaml

curl -sfL https://get.k3s.io | \
  env K3S_TOKEN="$K3S_TOKEN" \
  INSTALL_K3S_EXEC="server \
    --config /etc/rancher/k3s/config.yaml \
    --disable traefik \
    --disable servicelb \
    --disable metrics-server" \
  sh -

install -d -o vagrant -g vagrant /home/vagrant/.kube
install -o vagrant -g vagrant -m 600 \
  /etc/rancher/k3s/k3s.yaml /home/vagrant/.kube/config
