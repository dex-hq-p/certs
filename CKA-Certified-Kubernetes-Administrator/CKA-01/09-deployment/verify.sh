#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-09-deployment rollout status deployment/backend
kubectl -n cka-lab-09-deployment get service backend-svc
endpoints="$(kubectl -n cka-lab-09-deployment get endpoints backend-svc -o jsonpath='{.subsets[*].addresses[*].ip}')"
if [[ -z "$endpoints" ]]; then
  echo "Service backend-svc has no ready endpoints" >&2
  exit 1
fi
printf 'Service endpoints: %s\n' "$endpoints"
