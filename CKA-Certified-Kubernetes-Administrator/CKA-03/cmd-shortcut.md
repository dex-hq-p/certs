# CKA-03 — kubectl Command Shortcuts

## Đề bài

Tham khảo nhanh các alias dùng trong lúc luyện CKA.

## Chuẩn bị

Các alias chỉ áp dụng cho shell hiện tại. Chạy trong terminal dùng cho
cluster luyện tập.

## Solution

```bash
alias k=kubectl
alias kgp='k get pods'
alias kgn='k get nodes'
alias kgd='k get deploy'
alias ka='k apply -f'
alias krp='k run --dry-run=client -o yaml --image'
alias krd='k create deployment --dry-run=client -o yaml --image'
alias kn='k config set-context --current --namespace'
```

