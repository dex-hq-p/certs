# Lab 09 — Deployment and Service

## Task

Create a Deployment named `backend` with two replicas of
`hashicorp/http-echo`, argument `-text=hello-backend`, and container port
`5678`. Expose it with a ClusterIP Service named `backend-svc` on port `80`
targeting port `5678`.

## Run and verify

```bash
bash setup.sh
kubectl apply -f solution.yaml
bash verify.sh
bash cleanup.sh
```
