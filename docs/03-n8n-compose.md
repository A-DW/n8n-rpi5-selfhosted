# n8n and SQLite

I run n8n pinned to `n8nio/n8n:2.49.8` with SQLite, and I tested this configuration on my Raspberry Pi 5. The data directory `/home/node/.n8n` is a bind mount of the host directory `./n8n-data`, next to the compose file.

## Prepare the configuration

```bash
cp .env.example .env
chmod 600 .env
mkdir -p n8n-data
sudo chown 1000:1000 n8n-data
```

The n8n container runs as the `node` user (UID 1000), so it must be able to write to `n8n-data`.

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

I use `docker compose` (the Compose v2 plugin from the `docker-compose-v2` package) throughout this repository.

## Data safety

The left side of `./n8n-data:/home/node/.n8n` is a relative host path, so it resolves against the directory that contains the compose file. Running the file from a different directory can mount an empty `n8n-data` instead of your data. Confirm the mount source with `docker inspect n8n`.

Because this is a bind mount rather than a Docker-managed volume, `docker compose down -v` does not delete it, but deleting or overwriting the directory does. Keep `n8n-data` out of Git; `.gitignore` already excludes it.

Review logs before sharing them.

Reference: https://docs.n8n.io/deploy/host-n8n/configure-n8n/basic-configuration/use-environment-variables/database
