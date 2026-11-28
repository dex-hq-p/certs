#!/usr/bin/env bash
set -euo pipefail

existing="$(kubectl get nodes -l cka-lab-node-affinity=ssd -o jsonpath='{.items[0].metadata.name}')"
if [[ -n "$existing" ]]; then
  echo "A node already has the lab marker cka-lab-node-affinity=ssd" >&2
  exit 1
fi
existing="$(kubectl get nodes -l disktype=ssd -o jsonpath='{.items[0].metadata.name}')"
if [[ -n "$existing" ]]; then
  echo "A node already has disktype=ssd; refusing to alter a pre-existing label" >&2
  exit 1
fi
node="$(kubectl get nodes -l '!node-role.kubernetes.io/control-plane' -o jsonpath='{.items[0].metadata.name}')"
if [[ -z "$node" ]]; then
  echo "No worker node found; this lab requires at least one worker" >&2
  exit 1
fi
kubectl create namespace cka-lab-09-affinity --dry-run=client -o yaml | kubectl apply -f -
kubectl label node "$node" cka-lab-node-affinity=ssd --overwrite
printf 'Labeled worker %s with cka-lab-node-affinity=ssd\n' "$node"
