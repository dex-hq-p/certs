#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-08 --ignore-not-found
owner="$(kubectl get priorityclass high-priority -o jsonpath='{.metadata.labels.cka-lab}' 2>/dev/null || true)"
if [[ "$owner" == "resource-and-priority" ]]; then
  kubectl delete priorityclass high-priority
fi
