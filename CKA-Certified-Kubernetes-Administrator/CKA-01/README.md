# CKA Practice Labs — Set 01

Short, hands-on Kubernetes administration exercises. Each lab keeps its task,
setup, verification, cleanup, and reference solution together.

## Labs

| # | Topic | Directory |
|---|---|---|
| 06 | Deployment rollout | [06-deployment-rollout/](06-deployment-rollout/) |
| 07 | CronJob | [07-cronjob/](07-cronjob/) |
| 08 | Resources and PriorityClass | [08-resource-and-priority/](08-resource-and-priority/) |
| 09 | Deployment and Service | [09-deployment/](09-deployment/) |
| 09 | Node affinity | [09-node-affinity/](09-node-affinity/) |
| 10 | DNS | [10-dns/](10-dns/) |
| 10 | Ingress | [10-ingress/](10-ingress/) |
| 12 | NetworkPolicy | [12-network-policy/](12-network-policy/) |
| 13 | Storage, PV and PVC | [13-storage-pv-pvc/](13-storage-pv-pvc/) |
| 14 | EmptyDir | [14-empty-dir/](14-empty-dir/) |
| 15 | Pod debugging | [15-debug-pod/](15-debug-pod/) |
| 16 | Node troubleshooting | [16-troubleshoot-node/](16-troubleshoot-node/) |
| 17 | Service troubleshooting | [17-troubleshoot-service/](17-troubleshoot-service/) |

## Cluster maintenance

- [etcd backup and restore](maintenance/etcd-backup-restore.md)
- [Kubernetes upgrade](maintenance/kubernetes-upgrade.md)

## Using a lab

Use an isolated practice cluster. Labs use dedicated namespaces. The
PriorityClass and StorageClass labs also create named cluster-scoped
resources; their cleanup scripts remove those only when the lab ownership
label matches. Node affinity adds and later removes labels on one worker.

```bash
cd CKA-Certified-Kubernetes-Administrator/CKA-01/06-deployment-rollout
bash setup.sh
# Complete the task, then run:
bash verify.sh
bash cleanup.sh
```

Read each lab's prerequisites before running setup. In particular, Ingress
requires an Ingress controller, NetworkPolicy requires a policy-enforcing CNI,
and the storage lab requires a compatible `rancher.io/local-path` provisioner.
The node troubleshooting task requires privileged access to a disposable
cluster node; its scripts do not stop or restart kubelet for you.

Solutions are provided for self-study. Try the task before opening
`solution.yaml`.
