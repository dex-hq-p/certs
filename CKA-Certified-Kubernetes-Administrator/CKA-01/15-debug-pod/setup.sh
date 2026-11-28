#!/usr/bin/env bash
set -euo pipefail

kubectl create namespace cka-lab-15 --dry-run=client -o yaml | kubectl apply -f -
kubectl -n cka-lab-15 run broken-pod --image=nginxx:latest --restart=Never --dry-run=client -o yaml | kubectl apply -f -
