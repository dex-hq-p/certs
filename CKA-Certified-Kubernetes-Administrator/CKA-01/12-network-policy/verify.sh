#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-12 get networkpolicy
kubectl -n cka-lab-12 get pods --show-labels
