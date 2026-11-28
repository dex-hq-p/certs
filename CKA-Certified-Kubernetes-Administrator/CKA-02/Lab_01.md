# Lab 01 — ClusterRole and ServiceAccount

## Đề bài

Tạo ClusterRole `node-viewer` cho phép `get`, `list` trên `nodes` và
`nodes/status`. Tạo namespace `monitoring`, ServiceAccount `monitor-sa`, rồi
bind ClusterRole bằng ClusterRoleBinding. Xác nhận ServiceAccount được `get`
nodes nhưng không được `delete` nodes.

## Chuẩn bị

- Dùng cluster luyện tập có quyền tạo namespace và cluster-scoped RBAC.
- Các thao tác dưới đây không cần tạo workload.
- `ClusterRole` và `ClusterRoleBinding` áp dụng toàn cluster; không cấp thêm
  quyền ngoài yêu cầu.

## Solution

```bash
kubectl create namespace monitoring
kubectl create clusterrole node-viewer \
  --verb=get,list \
  --resource=nodes,nodes/status
kubectl create serviceaccount monitor-sa -n monitoring
kubectl create clusterrolebinding node-viewer-binding \
  --clusterrole=node-viewer \
  --serviceaccount=monitoring:monitor-sa

kubectl auth can-i get nodes \
  --as=system:serviceaccount:monitoring:monitor-sa
kubectl auth can-i delete nodes \
  --as=system:serviceaccount:monitoring:monitor-sa
```

Kết quả mong đợi lần lượt là `yes` và `no`.
