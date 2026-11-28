#!/usr/bin/env bash
set -euo pipefail

owner="$(kubectl get storageclass local-fast -o jsonpath='{.metadata.labels.cka-lab}' 2>/dev/null || true)"
if kubectl get storageclass local-fast >/dev/null 2>&1 && [[ "$owner" != "storage-pv-pvc" ]]; then
  echo "StorageClass local-fast already exists; refusing to reuse a shared resource" >&2
  exit 1
fi
kubectl create namespace cka-lab-13 --dry-run=client -o yaml | kubectl apply -f -
echo "Confirm the rancher.io/local-path provisioner is installed before continuing."
