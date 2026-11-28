#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-10 get service backend-svc
kubectl -n cka-lab-10 get endpoints backend-svc
