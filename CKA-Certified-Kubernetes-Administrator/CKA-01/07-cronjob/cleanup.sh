#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-07 --ignore-not-found
