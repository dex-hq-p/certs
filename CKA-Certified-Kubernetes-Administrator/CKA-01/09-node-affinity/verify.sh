#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-09-affinity get pod with-affinity -o wide
