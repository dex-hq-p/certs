#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-15 --ignore-not-found
