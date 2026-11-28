#!/usr/bin/env bash
set -euo pipefail

kubectl delete namespace cka-lab-10 --ignore-not-found
