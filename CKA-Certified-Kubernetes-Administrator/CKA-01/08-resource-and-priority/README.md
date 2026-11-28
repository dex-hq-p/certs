# Lab 08 — Resource Requests and PriorityClass

## Task

Create `resource-pod` with image `nginx:latest`, requests of `100m` CPU and
`128Mi` memory, and limits of `250m` CPU and `256Mi` memory. Create a
`PriorityClass` named `high-priority` with value `1000000`, then create
`priority-pod` using it.

## Run and verify

```bash
bash setup.sh
kubectl apply -f solution.yaml
bash verify.sh
bash cleanup.sh
```

`PriorityClass` is cluster-scoped; cleanup removes only the class named
`high-priority` and resources in this lab's namespace.
