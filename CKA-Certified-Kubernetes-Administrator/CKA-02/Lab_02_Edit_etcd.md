# Lab 02 — Edit Static Pod Manifest

## Đề bài

Tìm thư mục static pod manifest trên control-plane. Sao lưu `etcd.yaml` vào
`/tmp/etcd-backup.yaml`, sau đó thêm annotation `test: hello` vào metadata
của static Pod etcd bằng cách sửa trực tiếp manifest. Quan sát etcd Pod được
tạo lại; không dùng `kubectl edit`.

## Chuẩn bị

- Chỉ làm trên cluster dùng static Pod etcd và trên node control-plane.
- Dùng cluster có thể khôi phục nếu sửa manifest sai.
- Lưu ý: sửa manifest etcd có thể làm control plane tạm thời không khả dụng.
- Xác định đúng tên container/node; không giả định tên kind node cố định.

## Solution

```bash
# Trên control-plane node:
grep -n 'staticPodPath' /var/lib/kubelet/config.yaml
ls -l /etc/kubernetes/manifests/
sudo cp /etc/kubernetes/manifests/etcd.yaml /tmp/etcd-backup.yaml
sudo vi /etc/kubernetes/manifests/etcd.yaml
```

Trong `metadata`, thêm:

```yaml
annotations:
  test: hello
```

Kiểm tra manifest và Pod:

```bash
sudo grep -A4 '^metadata:' /etc/kubernetes/manifests/etcd.yaml
kubectl get pods -n kube-system -o wide | grep etcd
```

Để hoàn tác, khôi phục bản sao lưu:

```bash
sudo cp /tmp/etcd-backup.yaml /etc/kubernetes/manifests/etcd.yaml
```
