#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-17 rollout status deployment/backend
endpoints="$(kubectl -n cka-lab-17 get endpoints backend-svc -o jsonpath='{.subsets[*].addresses[*].ip}')"
if [[ -z "$endpoints" ]]; then
  echo "Service backend-svc has no ready endpoints; check its selector" >&2
  exit 1
fi
printf 'Service endpoints: %s\n' "$endpoints"
