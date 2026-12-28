#!/bin/bash
# EC2 User Data（Amazon Linux 2023）：第一次開機時安裝 Docker，並把網站跑起來。
# 只在第一次開機執行；改了內容要終止舊的 EC2，重開一台。
# 執行紀錄在 EC2 的 /var/log/cloud-init-output.log
set -euxo pipefail

# 合併前要換成組長的 Docker Hub 帳號（只填帳號名稱，不要填密碼或 token）
DOCKERHUB_USER="REPLACE_ME"

dnf install -y docker
systemctl enable --now docker

# 主機 80 -> 容器 8080
docker run -d --name agent-collab-site --restart unless-stopped \
  -p 80:8080 "${DOCKERHUB_USER}/agent-collab-site:latest"
