#!/usr/bin/env bash
set -euo pipefail

kubectl -n cka-lab-14 get pod empty-dir-pod
value="$(kubectl -n cka-lab-14 exec empty-dir-pod -- cat /tmp/test.txt)"
if [[ "$value" != "hello" ]]; then
  printf 'Expected /tmp/test.txt to contain hello, found: %s\n' "$value" >&2
  exit 1
fi
echo "emptyDir file contents verified"
