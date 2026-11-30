# n8n and SQLite

I pin the repository image to `n8nio/n8n:2.49.8` and use SQLite. The example stores `/home/node/.n8n` in a Docker volume. This reference mapping is not a verified export of my live storage layout.

## Prepare configuration

```bash
cp .env.example .env
chmod 600 .env
```

I replace all placeholders locally and never source the placeholder file as a shell script. For a new instance, `openssl rand -hex 32` can generate an encryption key. For an existing instance, I must preserve its original key.

## Validation and startup

```bash
docker compose config --quiet
```

Before starting, I need to verify the image tag and ARM64 support, the actual data mapping, certificate access, and recovery plan. Only after those checks should I run:

```bash
docker compose up -d
docker compose ps
docker compose logs --tail=100 n8n
```

I use the Compose implementation actually installed on my host. Logs need sanitization before sharing. Changing the Compose project can change the Docker volume name. I must not use `down -v` against persistent data I need.

Reference: https://docs.n8n.io/deploy/host-n8n/configure-n8n/basic-configuration/use-environment-variables/database
