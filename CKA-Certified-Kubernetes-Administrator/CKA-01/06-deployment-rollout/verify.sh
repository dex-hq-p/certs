#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-06 rollout status deployment/web-app
image="$(kubectl -n cka-lab-06 get deployment web-app -o jsonpath='{.spec.template.spec.containers[0].image}')"
if [[ "$image" != "nginx:1.25" ]]; then
  printf 'Expected rollback to nginx:1.25, found %s\n' "$image" >&2
  exit 1
fi
printf 'Deployment rolled back to %s\n' "$image"
