#!/usr/bin/env bash
set -euo pipefail

kubectl create namespace cka-lab-14 --dry-run=client -o yaml | kubectl apply -f -
