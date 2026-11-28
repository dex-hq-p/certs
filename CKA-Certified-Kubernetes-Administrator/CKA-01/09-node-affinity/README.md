# Lab 09 — Node Affinity

## Task

Create a Pod named `with-affinity` that requires a node labeled
`disktype=ssd`. Verify its scheduling and inspect node labels.

```bash
bash setup.sh
kubectl apply -f solution.yaml
kubectl get nodes --show-labels
bash verify.sh
bash cleanup.sh
```

Setup labels one worker with the dedicated label
`cka-lab-node-affinity=ssd`. Find it with
`kubectl get nodes -l cka-lab-node-affinity=ssd`, then add
`disktype=ssd` to that worker as part of the exercise. Cleanup removes the
exercise label and the dedicated marker it adds.
