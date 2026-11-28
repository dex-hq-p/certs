#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-15 wait --for=condition=Ready pod/broken-pod --timeout=120s
image="$(kubectl -n cka-lab-15 get pod broken-pod -o jsonpath='{.spec.containers[0].image}')"
if [[ "$image" != "nginx:latest" ]]; then
  printf 'Expected image nginx:latest, found %s\n' "$image" >&2
  exit 1
fi
