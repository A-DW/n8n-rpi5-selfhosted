# Cloudflare Tunnel

I created a CLI-managed named tunnel with a local credentials file. I use it for external integration endpoints while retaining private Tailscale access.

Outbound API calls do not require an inbound tunnel merely because they use API keys. Inbound webhooks and browser OAuth redirects are separate traffic flows.

## Setup templates

```text
cloudflared tunnel login
cloudflared tunnel create <TUNNEL_NAME>
cloudflared tunnel route dns <TUNNEL_NAME> n8n.example.com
```

These operations change Cloudflare state; they are not instructions to recreate my existing tunnel. An appropriate Cloudflare account and DNS setup are prerequisites.

I adapt `cloudflared/config.example.yml` locally. Placeholders and `.env` values are not automatically substituted into that YAML. The login certificate and tunnel credentials JSON are distinct sensitive files; neither belongs in Git.

```text
cloudflared tunnel --config /absolute/path/to/config.yml ingress validate
cloudflared tunnel --config /absolute/path/to/config.yml run <TUNNEL_NAME>
```

The reference origin must be reachable from the connector. `originServerName` matches the origin certificate hostname without disabling TLS verification. The reference policy permits selected callback/webhook paths and returns 404 for other paths; it is not a verified copy of my deployed ingress policy or a replacement for authentication.

I need to verify the callback n8n actually generates. A webhook URL override and a reachable tunnel route do not by themselves prove that OAuth uses the intended public URI.

Reference: https://developers.cloudflare.com/tunnel/features/locally-managed-tunnels/configuration-file/
