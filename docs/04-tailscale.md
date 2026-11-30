# Tailscale and private HTTPS

I use Tailscale for SSH and administration, and I tested HTTPS for n8n using certificates for my Tailscale hostname. n8n serves HTTPS directly from those certificate files.

```bash
tailscale status
tailscale ip -4
```

I keep real hostnames and addresses private. In this repository the hostname appears as `<HOSTNAME>.<TAILNET_NAME>.ts.net`.

## Certificate files

With HTTPS enabled for the tailnet, `tailscale cert` issues the certificate and key:

```text
sudo tailscale cert <HOSTNAME>.<TAILNET_NAME>.ts.net
```

Replace the placeholder before running it. I copy the resulting `.crt` and `.key` files into `~/n8n/certs` and mount that directory read-only into the container, with `N8N_SSL_CERT` and `N8N_SSL_KEY` pointing at the files inside it.

## Permissions

The container's user must be able to traverse the directory and read the key. My renewal script sets mode 644 on the copied files, so keep the directory itself private on the host.

## Renewal

I renew certificates with [`scripts/renew-certs.sh`](../scripts/renew-certs.sh), which issues a new certificate, copies it into `~/n8n/certs`, fixes ownership and permissions, and restarts the container so n8n loads the new files. A cron entry runs it on the 1st of every month at 00:00:

```text
0 0 1 * * ~/n8n/renew-certs.sh
```

Reference: https://tailscale.com/docs/reference/tailscale-cli
