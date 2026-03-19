#!/bin/sh

# 1. Thêm kho lưu trữ Community (nếu chưa có)
echo "--- Đang cấu hình Repositories ---"
echo "http://dl-cdn.alpinelinux.org/alpine/latest-stable/main" > /etc/apk/repositories
echo "http://dl-cdn.alpinelinux.org/alpine/latest-stable/community" >> /etc/apk/repositories

# 2. Cập nhật hệ thống và cài đặt Tailscale + các công cụ hỗ trợ
echo "--- Đang cài đặt Tailscale và công cụ ---"
apk update
apk add tailscale sudo htop bash

# 3. Cấu hình cho phép chạy TUN (quan trọng cho máy ảo/điện thoại)
modprobe tun

# 4. Thiết lập Tailscale chạy cùng hệ thống
echo "--- Kích hoạt dịch vụ hệ thống ---"
rc-update add tailscale
rc-service tailscale start

# 5. Mở login Tailscale
echo "--- CHUẨN BỊ LẤY LINK ĐĂNG NHẬP ---"
echo "Sau lệnh này, hãy copy link hiện ra để vào trình duyệt xác nhận."
tailscale up
