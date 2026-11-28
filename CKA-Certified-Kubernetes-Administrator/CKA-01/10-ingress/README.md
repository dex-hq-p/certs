# Lab 10 — Ingress

## Prerequisites

The cluster must have an Ingress controller that serves the `nginx`
IngressClass. This lab's setup creates the backend Deployment and Service;
it does not install a controller.

## Task

Create an Ingress named `backend-ingress` with class `nginx`, routing the
`/backend` prefix to `backend-svc:80`. Use the rewrite annotation shown in
`solution.yaml`.

```bash
bash setup.sh
kubectl apply -f solution.yaml
bash verify.sh
bash cleanup.sh
```
