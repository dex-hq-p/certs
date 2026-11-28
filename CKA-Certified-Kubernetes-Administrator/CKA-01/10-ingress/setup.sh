#!/usr/bin/env bash
set -euo pipefail

kubectl create namespace cka-lab-10-ingress --dry-run=client -o yaml | kubectl apply -f -
kubectl -n cka-lab-10-ingress apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: backend
spec:
  replicas: 1
  selector:
    matchLabels:
      app: backend
  template:
    metadata:
      labels:
        app: backend
    spec:
      containers:
        - name: echo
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
    app: backend
  ports:
    - port: 80
      targetPort: 5678
YAML
