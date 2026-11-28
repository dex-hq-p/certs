#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-06 --ignore-not-found
