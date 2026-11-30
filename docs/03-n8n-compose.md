# n8n and SQLite

I run n8n pinned to `n8nio/n8n:2.49.8` with SQLite, and I tested this configuration on my Raspberry Pi 5. The data directory `/home/node/.n8n` lives in a Docker volume.

## Prepare the configuration

```bash
cp .env.example .env
chmod 600 .env
```

Replace every placeholder in `.env`. For a new instance, generate the encryption key with:

```bash
openssl rand -hex 32
```

On an existing instance, keep the original key. Changing it makes stored credentials unreadable.

## Validate and start

```bash
docker compose config --quiet
docker compose up -d
docker compose ps
docker compose logs --tail=100 n8n
```

I use `docker compose` here. If your host only has the older `docker-compose`, use that command with the same arguments.

## Data safety

Compose derives the volume name from the project name, so running the file from a different directory or project can create an empty volume instead of reusing your data. Check your volume before switching. Never run `docker compose down -v` on data you need.

Review logs before sharing them.

Reference: https://docs.n8n.io/deploy/host-n8n/configure-n8n/basic-configuration/use-environment-variables/database
