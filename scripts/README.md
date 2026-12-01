# Operational scripts

These are the scripts I run on my machine, with identifying values replaced by placeholders. They expect the project in `~/n8n` and use `docker compose` (the Compose v2 plugin), matching my installation.

| Script | Purpose |
| --- | --- |
| `renew-certs.sh` | Issues a new Tailscale certificate, copies it to `~/n8n/certs`, fixes ownership and permissions, and restarts the n8n container |
| `backup.sh` | Archives `~/n8n/n8n-data/` to a dated `.tar.gz` in the home directory and lists existing backups |
| `update.sh` | Stops the container, pulls the pinned image given in `N8N_VERSION`, starts it again, and shows the last 50 log lines |

Make them executable with `chmod +x scripts/*.sh`. Replace `<HOSTNAME>.<TAILNET_NAME>.ts.net` in `renew-certs.sh` with your own hostname.

## Scheduling

I run certificate renewal monthly from cron:

```text
0 0 1 * * ~/n8n/renew-certs.sh
```

This runs on the 1st of each month at 00:00.

## Notes

- `renew-certs.sh` copies from `/root/` and uses `sudo`, so it needs an account with sudo rights.
- It sets mode 644 on the copied certificate and key so the container can read them. Keep that directory private on the host.
- `backup.sh` archives the data directory while n8n may be running. For a fully consistent backup, stop the container first.
- `update.sh` takes the tag from `N8N_VERSION`, so the version stays pinned and never falls back to `latest`.

See [backups and updates](../docs/07-backups-and-updates.md) and [Tailscale HTTPS](../docs/04-tailscale.md).
