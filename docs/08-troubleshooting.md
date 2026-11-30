# Troubleshooting

My previous discussions covered secure-cookie behavior, certificate paths, Docker private-key access, and certificate directory mounts. I have not recovered complete incident evidence for publication. The checks below are diagnostic guidance, not invented incident resolutions.

| Symptom | Checks |
| --- | --- |
| Secure-cookie warning | Actual HTTPS URL, protocol, TLS termination, trusted proxies |
| Private key unreadable | Container UID/GID, ownership, directory traversal, mount destination |
| TLS hostname mismatch | Requested hostname, certificate SANs, originServerName |
| Cloudflare 502 | Origin reachability, listening port, protocol, TLS verification |
| OAuth redirect mismatch | Exact n8n URI, Google registration, browser redirect |
| Webhook unavailable | Production/test path, workflow state, ingress routing |
| Empty instance | Compose project, mounted volume, actual data location |
| Credential decryption failure | Original encryption key and matching database |

```bash
docker compose ps
docker compose logs --tail=100 n8n
tailscale status
sudo ss -lntp
```

Output must be reviewed locally before sharing. For cloudflared logs, first establish whether it runs under systemd, Docker, or another supervisor.

I do not treat disabled TLS verification, world-readable keys, or disabled secure cookies as fixes for underlying configuration problems.

A future incident record should include the date, versions, sanitized error, verified cause or uncertainty, applied change, validation result, and recovery notes.
