# Lab 16 — Troubleshoot a Node

## Safety

Only do this on a disposable cluster you control. Stopping kubelet makes the
node report Unknown conditions and can disrupt workloads. These scripts do
not stop or restart kubelet.

## Task

On one worker, stop kubelet using your cluster's supported method. Observe
node conditions and kubelet logs, restart kubelet, and confirm the node
returns to Ready.

For kind, first discover the actual node container name instead of assuming
one:

```bash
kind get nodes --name cka
docker exec -it <worker-container> systemctl stop kubelet
kubectl get nodes
docker exec -it <worker-container> journalctl -u kubelet -n 30 --no-pager
docker exec -it <worker-container> systemctl start kubelet
kubectl get nodes
```

```bash
bash setup.sh
bash verify.sh
bash cleanup.sh
```

The verify script only displays current node status. There is no manifest
solution for this node-level exercise; follow the recovery commands above.
