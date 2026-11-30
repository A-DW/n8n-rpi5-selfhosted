# Self-hosted n8n on Raspberry Pi 5

I run n8n in Docker on a Raspberry Pi 5 with Ubuntu Server 24.04. I use SQLite for persistence, Tailscale for private access and administration, and a CLI-managed Cloudflare Tunnel for selected third-party callbacks and webhooks.

I keep this repository in English to document my setup and make a sanitized reference available to others. I pin container versions rather than using `latest`.

## Status and scope

This repository contains a reference configuration, not a copy of my live environment. The example deployment has not yet been validated against my current machine. No real credentials, domains, tailnet identifiers, databases, or certificates belong here.

My backup, restore, and update scripts currently live on my machine. I will only add reviewed, sanitized versions; this initial commit does not claim to include them.

## Architecture

```text
Private client -- Tailscale --> Raspberry Pi -- HTTPS --> n8n container
Third-party service -- HTTPS --> Cloudflare -- Tunnel --> cloudflared -- HTTPS --> n8n
n8n -- outbound HTTPS --> Google and other APIs
```

The Cloudflare connector runs on my infrastructure. Tailscale and Cloudflare Tunnel are separate network paths: Cloudflare traffic does not automatically travel through the tailnet. The exact connector placement and origin address must match the deployment.

n8n terminates origin HTTPS using a certificate for my Tailscale hostname. I use the public hostname only where external integrations require inbound access. Outbound API calls do not inherently require an inbound tunnel.

## Stack

- Raspberry Pi 5 and Ubuntu Server 24.04
- Docker installed through Ubuntu packages
- n8n image pinned to `n8nio/n8n:2.49.8`
- SQLite stored in a persistent Docker volume
- Tailscale SSH/private administration and HTTPS certificates
- CLI-managed Cloudflare Tunnel with a local credentials file
- Gmail OAuth2 and Google API integrations

## Repository

- `docker-compose.yml`: reference n8n service, not a migration script
- `.env.example`: sanitized configuration placeholders
- `cloudflared/config.example.yml`: restrictive callback/webhook ingress example
- `docs/deployment-notes.md`: setup boundaries, verification, and publication checklist
- `LICENSE`: MIT license for my original repository content, not n8n itself

## Before running

Read [the deployment notes](docs/deployment-notes.md). Copy `.env.example` to `.env` and replace every placeholder locally. Do not run this against an existing deployment until its data volume and encryption key have been identified and backed up.

The reference Compose file requires a compatible Compose implementation. Validate it locally with `docker compose config --quiet`, or the corresponding command for your installed implementation, before starting anything. Do not publish expanded configuration output: it may contain secrets.

## Security boundaries

I bind the published port to an explicitly configured host address, rather than every interface. Certificate mounts are read-only. I do not disable origin certificate verification in the Cloudflare example.

The tunnel example permits selected callback and production-webhook paths and rejects other paths. It is not a substitute for application authentication, webhook verification, tailnet policy, or local firewall rules. Third-party callback behavior must be tested before relying on this routing policy.

## License

My original documentation and configuration are licensed under MIT. n8n and other dependencies retain their own licenses.
