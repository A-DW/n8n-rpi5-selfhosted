# Backups and updates

I run backup, restore and update scripts on my machine and tested them there. Sanitized versions will be added to `scripts/` after review.

## What a backup must contain

- The SQLite database and any binary data.
- The n8n encryption key and local configuration.
- The deployed image tag and volume layout.

Keep an off-device copy and restrict who can read it. Do not copy a running SQLite database file blindly. Stop n8n first, or use a SQLite-aware backup method.

## Restore

I restore into a separate environment with the same n8n version and the original encryption key, then check that credentials decrypt and a harmless workflow runs. Keep schedules and webhooks from reaching production services during the test.

## Update

1. Read the release notes for migrations and breaking changes.
2. Take a consistent backup.
3. Change the pinned image tag.
4. Restart and check HTTPS, credentials, OAuth and webhooks.

Changing the tag back does not undo a database migration. To roll back, restore the pre-update backup.

Reference: https://docs.n8n.io/deploy/host-n8n/keep-n8n-running/backup-and-restore
