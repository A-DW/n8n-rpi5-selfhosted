# Tailscale and private HTTPS

I use Tailscale for SSH and administration. n8n serves HTTPS directly with certificates for my Tailscale hostname. This does not imply that I enabled Tailscale Serve, Funnel, or the Tailscale SSH feature.

```bash
tailscale status
tailscale ip -4
```

I keep real hostnames and address output private. My hostname placeholder is `<HOSTNAME>.<TAILNET_NAME>.ts.net`.

## Certificate template

```text
tailscale cert --cert-file=/restricted/path/host.crt --key-file=/restricted/path/host.key <HOSTNAME>.<TAILNET_NAME>.ts.net
```

After the required tailnet HTTPS settings are enabled, this template illustrates explicit output paths. It is not a command to paste unchanged.

The reference mount is read-only and uses `N8N_SSL_CERT` and `N8N_SSL_KEY`. The container needs narrowly scoped read/traversal permissions; making the private key world-readable is not the solution.

Renewal and installation of files obtained with `tailscale cert` require a local lifecycle procedure. That procedure, permission preservation, and application reload behavior still need to be reconciled with my local scripts. Certificate validity alone does not establish network privacy.

Reference: https://tailscale.com/docs/reference/tailscale-cli
