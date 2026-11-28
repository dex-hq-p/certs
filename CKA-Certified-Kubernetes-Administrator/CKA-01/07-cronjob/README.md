# Lab 07 — CronJob

## Task

Create a CronJob named `log-cleaner` that runs every two minutes using
`busybox:latest`. It should print `Cleaning logs...` and retain at most three
successful Jobs.

## Run and verify

```bash
bash setup.sh
kubectl apply -f solution.yaml
bash verify.sh
kubectl -n cka-lab-07 get jobs --watch
bash cleanup.sh
```

The expected manifest is in `solution.yaml`.
