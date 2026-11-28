# Lab 05 — PodDisruptionBudget

## Đề bài

Tạo Deployment `api` với 4 replica nginx và PodDisruptionBudget `api-pdb`
đảm bảo tối thiểu 3 Pod khả dụng (`minAvailable: 3`). Drain một node đang
chạy các Pod của Deployment để quan sát PDB bảo vệ availability.

## Chuẩn bị

- Chỉ chạy trên cluster luyện tập có thể drain worker.
- Kiểm tra vị trí các Pod trước khi chọn node:
  `kubectl get pods -l app=api -o wide`.
- Drain cordon node và evict Pod; sau bài cần uncordon node.
- PDB chỉ hạn chế voluntary eviction qua eviction API; không ngăn mọi dạng
  gián đoạn.

## Solution

```bash
kubectl create deployment api --image=nginx --replicas=4
kubectl create poddisruptionbudget api-pdb \
  --selector=app=api \
  --min-available=3

kubectl get deployment api
kubectl get pods -l app=api -o wide
kubectl get poddisruptionbudget api-pdb
```

Chọn worker có nhiều Pod `api` và thử drain. Nếu PDB chặn eviction, dừng
lệnh drain bằng `Ctrl-C`, rồi luôn khôi phục node:

```bash
kubectl drain <worker-node> --ignore-daemonsets --timeout=30s
kubectl uncordon <worker-node>
```

Nếu cần dọn bài sau lab:

```bash
kubectl delete deployment api
kubectl delete poddisruptionbudget api-pdb
```
