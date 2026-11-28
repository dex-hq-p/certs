#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-12 --ignore-not-found
