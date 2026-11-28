#!/usr/bin/env bash
set -euo pipefail

kubectl get storageclass local-fast
kubectl -n cka-lab-13 wait --for=jsonpath='{.status.phase}'=Bound pvc/data-pvc --timeout=120s
kubectl -n cka-lab-13 wait --for=condition=Ready pod/pod --timeout=120s
kubectl -n cka-lab-13 get pvc data-pvc
kubectl -n cka-lab-13 get pod pod -o wide
