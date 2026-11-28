#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-10-ingress --ignore-not-found
