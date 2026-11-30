# Backups and updates

I run these scripts on my machine and tested them there. They are in [`scripts/`](../scripts/README.md).

## Backup

[`scripts/backup.sh`](../scripts/backup.sh) archives the n8n data directory to a dated file in the home directory and lists existing backups:

```bash
tar -czf ~/n8n-backup-$(date +%Y%m%d).tar.gz ~/n8n/n8n-data/
ls -lh ~/n8n-backup-*.tar.gz
```

A backup must contain the SQLite database and any binary data, the n8n encryption key, and your local configuration. The data directory holds all of these. Keep an off-device copy and restrict who can read it. The archive is taken while n8n may be running, so for a fully consistent copy stop the container first.

## Restore

To restore, stop n8n, extract the archive so the data directory is back in place with the original encryption key, and start n8n again. I check that credentials decrypt and a harmless workflow runs. I have not published a restore script.

## Update

[`scripts/update.sh`](../scripts/update.sh) updates n8n to the pinned version you pass in `N8N_VERSION`:

```bash
N8N_VERSION=2.49.8 ./update.sh
```

Before updating:

1. Read the release notes for migrations and breaking changes.
2. Take a backup with `backup.sh`.
3. Update the tag in `docker-compose.yml` to match `N8N_VERSION`.
4. Run the script, then check HTTPS, credentials, OAuth and webhooks.

Changing the tag back does not undo a database migration. To roll back, restore the pre-update backup.

## Logs

```bash
docker logs --tail 50 n8n
docker logs -f n8n
docker logs --timestamps n8n
```

Reference: https://docs.n8n.io/deploy/host-n8n/keep-n8n-running/backup-and-restore
