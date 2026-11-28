# Lab 15 — Debug a Pod

## Task

The setup creates `broken-pod` with an invalid image name. Diagnose why it
does not become ready, then fix it to use `nginx:latest`.

```bash
bash setup.sh
kubectl -n cka-lab-15 describe pod broken-pod
# Correct the image, then:
bash verify.sh
bash cleanup.sh
```

Use `solution.yaml` as a reference for the corrected Pod.
