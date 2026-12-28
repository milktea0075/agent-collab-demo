#!/bin/bash
set -euo pipefail

# Placeholder until Docker Hub image is published
IMAGE="DOCKERHUB_USERNAME/agent-collab-site:latest"

dnf install -y docker
systemctl enable --now docker
docker pull "$IMAGE"
docker run -d --name agent-collab-site --restart unless-stopped -p 80:8080 "$IMAGE"
