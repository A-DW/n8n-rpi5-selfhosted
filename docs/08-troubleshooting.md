# Troubleshooting

These are the problems I ran into while testing this setup and the checks I use for each.

| Symptom | Checks |
| --- | --- |
| Secure-cookie warning | The URL is HTTPS, n8n runs with the right protocol, and the proxy chain is configured |
| Private key unreadable | Container UID/GID, file ownership, directory traversal, mount path |
| TLS hostname mismatch | Hostname requested, certificate names, `originServerName` |
| Cloudflare 502 | Origin reachable from the connector, port, protocol, TLS verification |
| OAuth redirect mismatch | URI shown by n8n versus URI registered with Google |
| Webhook not reachable | Production versus test path, workflow active, ingress rules |
| Empty n8n after redeploy | Directory the compose file runs from (`./n8n-data` is relative), mount source in `docker inspect n8n`, data location |
| Credentials cannot decrypt | Original encryption key and matching database |

```bash
docker compose ps
docker compose logs --tail=100 n8n
tailscale status
sudo ss -lntp
```

For cloudflared, check how it runs on your host (systemd, Docker or another supervisor) before reading its logs.

Sanitize any output before sharing it: remove tokens, cookies, authorization codes, account emails and real hostnames.

I fix the underlying cause. I do not disable TLS verification, turn off secure cookies or make a private key world-readable to silence an error.
