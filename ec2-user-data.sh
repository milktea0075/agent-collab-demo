#!/bin/bash
set -euo pipefail

# Amazon Linux 2023 EC2 User Data
IMAGE="zavier0075/agent-collab-site:latest"

dnf install -y docker
systemctl enable --now docker
docker pull "$IMAGE"
docker run -d --name agent-collab-site --restart unless-stopped -p 80:8080 "$IMAGE"
