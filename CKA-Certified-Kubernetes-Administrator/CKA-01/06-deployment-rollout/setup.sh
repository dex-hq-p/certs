#!/usr/bin/env bash
set -euo pipefail

kubectl create namespace cka-lab-06 --dry-run=client -o yaml | kubectl apply -f -
kubectl -n cka-lab-06 apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-app
spec:
  replicas: 3
  selector:
    matchLabels:
      app: web-app
  template:
    metadata:
      labels:
        app: web-app
    spec:
      containers:
        - name: nginx
          image: nginx:1.25
YAML
