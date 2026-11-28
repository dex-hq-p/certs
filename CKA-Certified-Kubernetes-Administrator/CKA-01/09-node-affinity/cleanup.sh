#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-09-affinity --ignore-not-found
while IFS= read -r node; do
  [[ -z "$node" ]] && continue
  disktype="$(kubectl get node "$node" -o jsonpath='{.metadata.labels.disktype}')"
  if [[ "$disktype" == "ssd" ]]; then
    kubectl label node "$node" disktype-
  fi
  kubectl label node "$node" cka-lab-node-affinity-
done < <(kubectl get nodes -l cka-lab-node-affinity=ssd -o jsonpath='{range .items[*]}{.metadata.name}{"\n"}{end}')
