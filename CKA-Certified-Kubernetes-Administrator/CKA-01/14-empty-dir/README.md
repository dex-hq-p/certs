# Lab 14 — EmptyDir

## Task

Create `empty-dir-pod` using `alpine:latest`. Mount an `emptyDir` volume at
`/tmp`, write `hello` to `/tmp/test.txt`, and keep the container running.
Verify the file from inside the Pod.

```bash
bash setup.sh
kubectl apply -f solution.yaml
kubectl -n cka-lab-14 exec empty-dir-pod -- cat /tmp/test.txt
bash verify.sh
bash cleanup.sh
```
