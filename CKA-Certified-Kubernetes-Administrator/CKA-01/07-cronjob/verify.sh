#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-07 get cronjob log-cleaner
schedule="$(kubectl -n cka-lab-07 get cronjob log-cleaner -o jsonpath='{.spec.schedule}')"
history_limit="$(kubectl -n cka-lab-07 get cronjob log-cleaner -o jsonpath='{.spec.successfulJobsHistoryLimit}')"
if [[ "$schedule" != "*/2 * * * *" || "$history_limit" != "3" ]]; then
  printf 'Unexpected schedule/history limit: %s / %s\n' "$schedule" "$history_limit" >&2
  exit 1
fi
