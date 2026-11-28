#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-17 --ignore-not-found
