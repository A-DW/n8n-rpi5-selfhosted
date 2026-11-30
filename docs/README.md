# Documentation

I document my Raspberry Pi n8n project in English and keep identifying values outside this repository.

## Chapters

1. [Hardware and OS](01-hardware-and-os.md)
2. [Docker installation](02-docker-installation.md)
3. [n8n and SQLite](03-n8n-compose.md)
4. [Tailscale HTTPS](04-tailscale.md)
5. [Cloudflare Tunnel](05-cloudflare-tunnel.md)
6. [Google authentication](06-google-authentication.md)
7. [Backups and updates](07-backups-and-updates.md)
8. [Troubleshooting](08-troubleshooting.md)
9. [Docker compatibility](09-docker-compatibility.md)

## Status

I have tested this setup on my own Raspberry Pi 5. The files in this repository are sanitized: real domains, hostnames, addresses, identifiers, and credentials are replaced with placeholders, so they must be adapted before use. Your environment may differ from mine, so validate each step locally.

My local backup, restore, and update scripts are in use on my machine. I will publish sanitized versions in `scripts/` once they have been reviewed for identifying values.

See also [deployment boundaries](deployment-notes.md), [script status](../scripts/README.md), [workflow examples](../workflows/examples/README.md), and [security](../SECURITY.md).
