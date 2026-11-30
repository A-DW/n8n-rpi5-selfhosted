# Tailscale and private HTTPS

I use Tailscale for SSH and administration, and I tested HTTPS for n8n using certificates for my Tailscale hostname. n8n serves HTTPS directly from those certificate files.

```bash
tailscale status
tailscale ip -4
```

I keep real hostnames and addresses private. In this repository the hostname appears as `<HOSTNAME>.<TAILNET_NAME>.ts.net`.

## Certificate files

With HTTPS enabled for the tailnet, `tailscale cert` writes the certificate and key to paths you choose:

```text
tailscale cert --cert-file=/restricted/path/host.crt --key-file=/restricted/path/host.key <HOSTNAME>.<TAILNET_NAME>.ts.net
```

Replace the placeholders before running it. I mount the certificate directory read-only into the container and set `N8N_SSL_CERT` and `N8N_SSL_KEY` to the file paths inside it.

## Permissions

The container's user must be able to traverse the directory and read the key. Grant exactly that access. Do not make the private key world-readable.

## Renewal

Certificates issued with `tailscale cert` are files you manage. When they renew, the files in the mounted directory must be updated and n8n restarted so it loads them. Set that up for your host.

Reference: https://tailscale.com/docs/reference/tailscale-cli
