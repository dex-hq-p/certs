# CKA-03 — Extra kubectl Shortcuts

## Đề bài

Tham khảo nhanh các lệnh thường dùng khi thao tác với cluster.

## Chuẩn bị

Các alias chỉ áp dụng cho shell hiện tại. Chạy trong terminal dùng cho
cluster luyện tập.

## Solution

```bash
alias k=kubectl
alias kgp='k get pods'
alias kgn='k get nodes'
alias kgd='k get deployments'
alias kgs='k get services'
alias ka='k apply -f'
alias krp='k run --dry-run=client -o yaml --image'
alias krd='k create deployment --dry-run=client -o yaml --image'
alias kn='k config set-context --current --namespace'
```
