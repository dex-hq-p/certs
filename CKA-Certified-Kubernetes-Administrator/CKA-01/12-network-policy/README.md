# Lab 12 — NetworkPolicy

## Prerequisites

Use a cluster whose CNI enforces NetworkPolicy. Policies are accepted by the
API even when the network plugin does not enforce them.

## Task

In namespace `cka-lab-12`, deny ingress to all Pods, then allow ingress only
from Pods labeled `app=backend`. Apply the manifests from `solution.yaml`
after attempting the task.

```bash
bash setup.sh
# Create and test the policies, then compare with:
kubectl apply -f solution.yaml
bash verify.sh
bash cleanup.sh
```
