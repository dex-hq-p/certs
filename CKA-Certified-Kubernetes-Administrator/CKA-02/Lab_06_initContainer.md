# Lab 06 — Init Container

## Đề bài

Tạo Pod có init container `init-check` dùng BusyBox, đợi 10 giây rồi in
`init done`. Container chính chỉ chạy sau khi init container hoàn tất. Xác
nhận thứ tự bằng `kubectl describe pod`.

## Chuẩn bị

- Init container chạy hoàn tất trước khi container chính khởi động.
- Dùng image BusyBox có sẵn tag; container chính phải tiếp tục chạy để có thể
  quan sát trạng thái Pod.

## Solution

Tạo `init-pod.yaml`:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: myapp-pod
spec:
  initContainers:
    - name: init-check
      image: busybox:1.36
      command:
        - sh
        - -c
        - sleep 10; echo init done
  containers:
    - name: myapp-container
      image: busybox:1.36
      command:
        - sh
        - -c
        - sleep 3600
```

Áp dụng và kiểm tra:

```bash
kubectl apply -f init-pod.yaml
kubectl describe pod myapp-pod
kubectl logs myapp-pod -c init-check
kubectl get pod myapp-pod
```
