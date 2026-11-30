#!/bin/bash
# Renew the Tailscale certificate for the n8n host and restart n8n.
# Replace the placeholder hostname before use.

HOSTNAME="<HOSTNAME>.<TAILNET_NAME>.ts.net"
CERT_DIR=~/n8n/certs

# Generate new certificate
sudo tailscale cert "$HOSTNAME"

# Copy to n8n folder
sudo cp /root/"$HOSTNAME".crt "$CERT_DIR"/
sudo cp /root/"$HOSTNAME".key "$CERT_DIR"/

# Fix permissions
sudo chown $USER:$USER "$CERT_DIR"/*
chmod 644 "$CERT_DIR"/*

# Restart container
cd ~/n8n
docker-compose restart n8n

echo "Certificates renewed successfully!"
