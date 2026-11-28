#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-08 get pod resource-pod priority-pod
kubectl get priorityclass high-priority
requests="$(kubectl -n cka-lab-08 get pod resource-pod -o jsonpath='{.spec.containers[0].resources.requests.cpu},{.spec.containers[0].resources.requests.memory}')"
limits="$(kubectl -n cka-lab-08 get pod resource-pod -o jsonpath='{.spec.containers[0].resources.limits.cpu},{.spec.containers[0].resources.limits.memory}')"
class="$(kubectl -n cka-lab-08 get pod priority-pod -o jsonpath='{.spec.priorityClassName}')"
value="$(kubectl get priorityclass high-priority -o jsonpath='{.value}')"
if [[ "$requests" != "100m,128Mi" || "$limits" != "250m,256Mi" || "$class" != "high-priority" || "$value" != "1000000" ]]; then
  printf 'Resource/PriorityClass requirements not met (requests=%s limits=%s class=%s value=%s)\n' "$requests" "$limits" "$class" "$value" >&2
  exit 1
fi
