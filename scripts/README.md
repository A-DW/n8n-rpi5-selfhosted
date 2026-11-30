# Operational scripts

My backup, restore, and update scripts run on my machine. They are not published here yet: I am reviewing them for identifying values (domains, usernames, addresses, paths, resource IDs, and secrets) before adding sanitized versions.

Planned filenames are `backup.sh`, `restore.sh`, and `update.sh`.

Before a script is added, I check it for secrets, storage assumptions, database consistency, permissions, quoting, failure handling, destructive operations, and logging. Scheduled jobs are reviewed separately.

See [backup and update requirements](../docs/07-backups-and-updates.md).
