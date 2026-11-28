# Lab 10 — Kubernetes Service DNS

## Task

Understand the fully qualified Service DNS format:

```text
<service-name>.<namespace>.svc.cluster.local
```

Use the provided `backend-svc` and resolve
`backend-svc.cka-lab-10.svc.cluster.local` from inside the cluster. Compare
`kubectl get svc` with `kubectl get svc -A`.

```bash
bash setup.sh
kubectl -n cka-lab-10 run dns-test --rm -it --restart=Never \
  --image=busybox:1.36 -- nslookup backend-svc.cka-lab-10.svc.cluster.local
bash verify.sh
bash cleanup.sh
```
