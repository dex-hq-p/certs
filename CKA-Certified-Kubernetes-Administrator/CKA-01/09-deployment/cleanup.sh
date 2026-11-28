#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-09-deployment --ignore-not-found
