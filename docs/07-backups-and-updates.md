# Backups and updates

I keep operational scripts locally. Their full current contents have not been recovered for this repository. The following are recovery requirements, not claims about existing scheduled jobs or completed restore tests.

## Recovery requirements

- A consistent SQLite backup and any associated binary data.
- The original encryption key and required local configuration.
- The deployed application version and actual storage mapping.
- Protected recovery material and an off-device copy.
- Defined retention, failure monitoring, and a controlled restore test.

A live database file should not be copied blindly. A controlled application stop or a tested SQLite-aware backup procedure is needed for consistency.

A restore rehearsal should use an isolated environment and prevent schedules, webhooks, or credentials from affecting production services. It must verify database access, credential decryption, required files, and a harmless workflow.

## Update requirements

Before adopting another fixed tag, review release notes and migrations, take a consistent backup, test representative workflows, and define a maintenance window and recovery plan. After updating, check HTTPS, credentials, OAuth, and webhook behavior.

Changing the image tag back is not a guaranteed rollback after database migrations. Recovery may require restoring the matching pre-update data and configuration.

Reference: https://docs.n8n.io/deploy/host-n8n/keep-n8n-running/backup-and-restore
