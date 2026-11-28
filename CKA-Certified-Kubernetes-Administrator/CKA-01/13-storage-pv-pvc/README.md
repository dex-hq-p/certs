# Lab 13 — StorageClass, PVC and Pod

## Prerequisites

This example uses the `rancher.io/local-path` provisioner. Confirm that it is
installed and that no conflicting `local-fast` StorageClass exists.

## Task

Create a `local-fast` StorageClass with `WaitForFirstConsumer`, a `1Gi`
ReadWriteOnce PVC named `data-pvc`, and a Pod named `pod` that mounts the
claim at `/data`.

```bash
bash setup.sh
kubectl apply -f solution.yaml
bash verify.sh
bash cleanup.sh
```
