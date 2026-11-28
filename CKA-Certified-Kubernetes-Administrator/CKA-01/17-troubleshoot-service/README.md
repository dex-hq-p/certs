# Lab 17 — Troubleshoot a Service

## Task

The setup creates a working `backend` Deployment and a Service whose selector
does not match its Pods. Diagnose the empty endpoints, correct the selector
to `app=backend`, and confirm the Service has endpoints.

```bash
bash setup.sh
kubectl -n cka-lab-17 describe service backend-svc
kubectl -n cka-lab-17 get endpoints backend-svc
# Fix the selector, then:
bash verify.sh
bash cleanup.sh
```

`solution.yaml` contains the corrected Service.
