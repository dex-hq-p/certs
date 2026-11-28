#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-13 --ignore-not-found
owner="$(kubectl get storageclass local-fast -o jsonpath='{.metadata.labels.cka-lab}' 2>/dev/null || true)"
if [[ "$owner" == "storage-pv-pvc" ]]; then
  kubectl delete storageclass local-fast
fi
