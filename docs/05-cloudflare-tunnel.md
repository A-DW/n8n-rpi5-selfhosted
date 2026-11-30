# Cloudflare Tunnel

I use a CLI-managed named tunnel with a local credentials file for inbound traffic from third-party services, and I tested it on my setup. Private access stays on Tailscale.

Outbound API calls from n8n do not need an inbound tunnel. The tunnel is for inbound webhooks and OAuth callbacks.

## Create the tunnel

```text
cloudflared tunnel login
cloudflared tunnel create <TUNNEL_NAME>
cloudflared tunnel route dns <TUNNEL_NAME> n8n.example.com
```

These commands change your Cloudflare account, so run them once for a new tunnel. The login certificate and the tunnel credentials JSON are both secrets; never commit either.

## Configure

Copy `cloudflared/config.example.yml` to a local file, replace the placeholders, and keep that file out of Git. The file does not read `.env`, so write the real values into it.

```text
cloudflared tunnel --config /absolute/path/to/config.yml ingress validate
cloudflared tunnel --config /absolute/path/to/config.yml run <TUNNEL_NAME>
```

The origin is the n8n HTTPS address. `originServerName` is the certificate hostname, so TLS verification stays on.

## Ingress policy

The example allows only the OAuth2 callback and production webhook paths and returns 404 for everything else, so the editor and test webhooks are not exposed. The path allowlist is not authentication. Verify webhook signatures where the sender supports them.

## OAuth callback URL

Compare the callback URL shown in the n8n credential with the one registered with Google. The tunnel route does not change the URL n8n generates.

Reference: https://developers.cloudflare.com/tunnel/features/locally-managed-tunnels/configuration-file/
