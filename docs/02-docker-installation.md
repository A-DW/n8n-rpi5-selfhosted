# Docker installation

I installed Docker using Ubuntu packages. The corrected form of my recalled command is:

```bash
sudo apt update
sudo apt install docker.io docker-compose -y
```

This is installation history, not a recommendation to install legacy Compose on a new host.

## Verify the actual installation

```bash
docker --version
docker compose version
docker-compose --version
apt-cache policy docker.io docker-compose docker-compose-v2
sudo systemctl status docker --no-pager
```

A Compose command may be absent. I need the actual results before asserting exact versions or compatibility. Access to the Docker daemon is highly privileged; Docker-group membership is not a harmless permission change.

Docker's upstream package repository is a separate installation route. Changing package sources requires a maintenance plan, backups, and preservation of storage mappings.

Reference: https://docs.docker.com/engine/install/ubuntu/
