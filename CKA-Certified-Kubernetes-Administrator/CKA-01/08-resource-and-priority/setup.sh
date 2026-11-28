#!/usr/bin/env bash
set -euo pipefail

owner="$(kubectl get priorityclass high-priority -o jsonpath='{.metadata.labels.cka-lab}' 2>/dev/null || true)"
if kubectl get priorityclass high-priority >/dev/null 2>&1 && [[ "$owner" != "resource-and-priority" ]]; then
  echo "PriorityClass high-priority already exists; refusing to reuse a shared resource" >&2
  exit 1
fi
kubectl create namespace cka-lab-08 --dry-run=client -o yaml | kubectl apply -f -
