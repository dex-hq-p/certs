# Lab 06 — Deployment Rollout

Practice updating a Deployment, tracking rollout history, and rolling back.

## Task

Create a `web-app` Deployment with three replicas using `nginx:1.25`. Update
its image to `nginx:1.27`, wait for the rollout, inspect its history, then
roll back and confirm the previous image is restored.

## Run

```bash
bash setup.sh
kubectl -n cka-lab-06 describe deployment web-app
kubectl -n cka-lab-06 set image deployment/web-app nginx=nginx:1.27
kubectl -n cka-lab-06 rollout status deployment/web-app
kubectl -n cka-lab-06 rollout history deployment/web-app
kubectl -n cka-lab-06 rollout undo deployment/web-app
bash verify.sh
bash cleanup.sh
```

The setup uses `nginx:1.25` as the starting version. See `solution.yaml` for
the expected post-rollback Deployment state.
