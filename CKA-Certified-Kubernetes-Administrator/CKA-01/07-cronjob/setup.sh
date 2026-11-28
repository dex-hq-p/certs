#!/usr/bin/env bash
set -euo pipefail

kubectl create namespace cka-lab-07 --dry-run=client -o yaml | kubectl apply -f -
