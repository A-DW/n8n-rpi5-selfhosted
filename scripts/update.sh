#!/bin/bash
# Update n8n to a pinned version.
# Usage: N8N_VERSION=<tag> ./update.sh

cd ~/n8n

# Stop container
docker-compose down

# Pull the pinned image
docker pull "n8nio/n8n:${N8N_VERSION:?Set N8N_VERSION to the pinned tag}"

# Start with the new image
docker-compose up -d

# Check logs
docker logs --tail 50 n8n
