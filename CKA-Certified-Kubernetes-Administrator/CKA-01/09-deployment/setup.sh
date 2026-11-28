#!/usr/bin/env bash
set -euo pipefail

kubectl create namespace cka-lab-09-deployment --dry-run=client -o yaml | kubectl apply -f -
