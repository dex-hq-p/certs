#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-10-ingress get ingress backend-ingress
kubectl -n cka-lab-10-ingress get service backend-svc endpoints
