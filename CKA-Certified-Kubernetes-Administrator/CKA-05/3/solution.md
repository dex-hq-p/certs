# CKA-05 — Solution 03: ConfigMap and Secret

## Đề bài

Giải Exercise 03 trong [đề bài](3.md): cung cấp cấu hình qua ConfigMap và
Secret cho Pod `app`, đồng thời mount ConfigMap tại `/etc/config/`.

## Chuẩn bị

Tạo tài nguyên trong namespace `exercise-03`. Secret dùng `stringData`;
giá trị được biểu diễn bằng Base64 trong API response, còn mã hóa at rest
phụ thuộc cấu hình cluster. Không commit credentials thật vào repository.

## Solution

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: exercise-03
---
apiVersion: v1
kind: ConfigMap
metadata:
  name: app-config
  namespace: exercise-03
data:
  APP_MODE: production
  LOG_LEVEL: debug
---
apiVersion: v1
kind: Secret
metadata:
  name: db-creds
  namespace: exercise-03
type: Opaque
stringData:
  DB_USER: admin
  DB_PASS: s3cretP@ss
---
apiVersion: v1
kind: Pod
metadata:
  name: app
  namespace: exercise-03
spec:
  containers:
    - name: app
      image: busybox:1.36
      command:
        - sh
        - -c
        - sleep 3600
      env:
        - name: APP_MODE
          valueFrom:
            configMapKeyRef:
              name: app-config
              key: APP_MODE
        - name: LOG_LEVEL
          valueFrom:
            configMapKeyRef:
              name: app-config
              key: LOG_LEVEL
        - name: DB_USER
          valueFrom:
            secretKeyRef:
              name: db-creds
              key: DB_USER
        - name: DB_PASS
          valueFrom:
            secretKeyRef:
              name: db-creds
              key: DB_PASS
      volumeMounts:
        - name: app-config
          mountPath: /etc/config
          readOnly: true
  volumes:
    - name: app-config
      configMap:
        name: app-config
```

Lưu manifest tạm thời thành `solution.yaml`, áp dụng, rồi kiểm tra:

```bash
kubectl apply -f solution.yaml
kubectl -n exercise-03 wait --for=condition=Ready pod/app --timeout=120s
kubectl -n exercise-03 exec app -- sh -c 'test "$APP_MODE" = production && test "$LOG_LEVEL" = debug'
kubectl -n exercise-03 exec app -- sh -c 'test -n "$DB_USER" && test -n "$DB_PASS"'
kubectl -n exercise-03 exec app -- ls -l /etc/config/
kubectl -n exercise-03 exec app -- cat /etc/config/APP_MODE /etc/config/LOG_LEVEL
```
