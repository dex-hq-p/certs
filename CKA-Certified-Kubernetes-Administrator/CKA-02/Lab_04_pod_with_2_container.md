# Lab 04 — Multi-Container Pod

## Đề bài

Tạo Pod `multi-container` có hai container `writer` và `reader`, cùng mount
một `emptyDir` tại `/var/log`. `writer` ghi timestamp vào
`/var/log/app.log` mỗi 5 giây; `reader` chạy `tail -f` trên file đó. Kiểm tra
log của container reader tăng dần theo thời gian.

## Chuẩn bị

- Dùng namespace hiện tại hoặc namespace luyện tập riêng.
- Hai container trong cùng Pod có thể chia sẻ volume.
- `emptyDir` tồn tại trong vòng đời của Pod và bị xóa khi Pod bị xóa.

## Solution

Tạo `multi-container.yaml`:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: multi-container
spec:
  containers:
    - name: writer
      image: busybox:1.36
      command:
        - sh
        - -c
        - |
          while true; do
            date >> /var/log/app.log
            sleep 5
          done
      volumeMounts:
        - name: shared-log
          mountPath: /var/log
    - name: reader
      image: busybox:1.36
      command:
        - sh
        - -c
        - tail -f /var/log/app.log
      volumeMounts:
        - name: shared-log
          mountPath: /var/log
  volumes:
    - name: shared-log
      emptyDir: {}
```

Áp dụng và theo dõi log:

```bash
kubectl apply -f multi-container.yaml
kubectl get pod multi-container
kubectl logs multi-container -c reader --follow
```
