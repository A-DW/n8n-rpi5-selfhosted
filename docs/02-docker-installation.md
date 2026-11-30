# Docker installation

I installed Docker on my Raspberry Pi 5 from Ubuntu's own packages and tested everything that follows on that installation.

```bash
sudo apt update
sudo apt install docker.io docker-compose -y
```

## Verify

```bash
docker --version
docker compose version
docker-compose --version
apt-cache policy docker.io docker-compose docker-compose-v2
sudo systemctl status docker --no-pager
```

I use these commands to confirm the installed Docker and Compose versions on a host. Which Compose command exists depends on the packages installed, so check the actual output on yours.

## Permissions

Access to the Docker daemon is highly privileged. Treat Docker-group membership like root access and grant it deliberately.

## Alternative

Docker also publishes its own Ubuntu package repository and Compose plugin. I used the Ubuntu packages. If you switch sources on an existing host, back up first and keep your volumes.

Reference: https://docs.docker.com/engine/install/ubuntu/
