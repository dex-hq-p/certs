#!/usr/bin/env bash
set -euo pipefail

kubectl create namespace cka-lab-17 --dry-run=client -o yaml | kubectl apply -f -
kubectl -n cka-lab-17 apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: backend
spec:
  replicas: 2
  selector:
    matchLabels:
      app: backend
  template:
    metadata:
      labels:
        app: backend
    spec:
      containers:
        - name: http-echo
          image: hashicorp/http-echo:latest
          args: ["-text=hello-backend"]
          ports:
            - containerPort: 5678
---
apiVersion: v1
kind: Service
metadata:
  name: backend-svc
spec:
  selector:
    app: backendd
  ports:
    - port: 80
      targetPort: 5678
YAML
