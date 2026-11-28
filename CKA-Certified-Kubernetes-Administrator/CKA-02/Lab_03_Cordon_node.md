# Lab 03 — Cordon and Uncordon a Node

## Đề bài

Đặt một worker node ở trạng thái không nhận Pod mới nhưng không di dời các
Pod đang chạy. Sau đó đưa node về trạng thái schedule bình thường. Không dùng
taint hoặc drain.

## Chuẩn bị

- Chọn một worker node trong cluster luyện tập.
- Lấy đúng tên node bằng `kubectl get nodes`; không dùng tên node hardcode.
- `cordon` chỉ ngăn scheduling Pod mới, không dừng workload hiện tại.

## Solution

```bash
kubectl get nodes
kubectl cordon <worker-node>
kubectl get nodes
kubectl uncordon <worker-node>
kubectl get nodes
```

Khi cordon, trạng thái node hiển thị `SchedulingDisabled`; sau uncordon,
node có thể nhận Pod mới trở lại.
