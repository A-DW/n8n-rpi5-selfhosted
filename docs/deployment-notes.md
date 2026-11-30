# Deployment notes and verification boundaries

## My installation history

I installed Docker using Ubuntu packages, rather than adding Docker's upstream package repository. The command I recall is `sudo apt install docker.io docker-compose -y`. This documents the package source, not a verified inventory of my current versions.

Before documenting exact compatibility, I check locally:

```bash
docker --version
docker compose version
docker-compose --version
apt-cache policy docker.io docker-compose docker-compose-v2
```

Some commands may not exist on my machine. I record the actual results instead of assuming a Compose generation from a remembered installation command. The reference Compose file is not a claim of compatibility with legacy Compose.

## Version and data safety

I selected `n8nio/n8n:2.49.8` for this repository. This is not a statement that I tested this exact tag on my Raspberry Pi. Before deployment I verify that the registry provides the tag and an ARM64 image, review release notes, and test compatibility with my workflows. I do not replace a working deployment just to match this example.

The named volume in the example is for a reference deployment. Compose project names affect volume names: using a different project can create an empty volume rather than reuse existing data. I identify my live volume before adapting the file.

For an existing instance I preserve the original encryption key. I back up the SQLite database, any associated runtime data, the encryption key, and required configuration through a consistent backup procedure. I do not copy a live SQLite database blindly or run `docker compose down -v` against data I need.

## HTTPS and certificate handling

I serve HTTPS directly from n8n using `N8N_SSL_CERT` and `N8N_SSL_KEY`. The reference container reads certificates from a read-only directory mount. I grant its actual runtime UID/GID the minimum access needed to traverse the directory and read the certificate/key. I do not make private keys world-readable.

Certificate issuance and renewal remain local operational responsibilities. I verify renewal and whether a container restart is needed to load renewed files. I do not assume automatic renewal merely because a certificate was issued through Tailscale.

The reference publishes on an explicit Tailscale host address. That address must exist when Docker binds the port. The cloudflared origin must be reachable from the connector's actual network namespace. If the connector runs in another container, localhost and host routing require a different configuration.

The Cloudflare example sets the origin TLS server name to the certificate hostname. I retain certificate verification rather than using `noTLSVerify`. I validate the real forwarded-header chain before choosing `N8N_PROXY_HOPS`; the example value is not proof of the deployment topology.

## Google APIs and callbacks

I use Gmail OAuth2 and API keys for other Google API requests. The required credential type depends on the operation and resource. I do not assume an API key grants access to private Drive files or Sheets. I document each integration against the actual authentication mechanism it uses.

I keep API keys, client secrets, access tokens, and refresh tokens outside this repository. I restrict keys to the APIs and application context that support my actual use case.

OAuth redirect URIs must match the callback shown by n8n and the URI registered with Google. A private editor URL and a public webhook URL do not by themselves prove that n8n generates the desired public OAuth callback. I verify this explicitly; the tunnel route alone does not rewrite the generated URI.

The sample tunnel permits the OAuth2 callback and production webhook paths only. It intentionally excludes the editor, test webhook paths, and other endpoints. Additional trigger routes must be reviewed individually. I test OAuth end-to-end before documenting it as working. An OAuth browser redirect also requires the initiating browser to reach the callback.

## Troubleshooting records to reconcile

My earlier work included HTTPS/secure-cookie behavior, certificate paths, private-key readability in Docker, and certificate directory mounts. These are topics to reconcile with my current files, not a claim that historical suggestions were all correct or are still deployed. I will only add exact errors and resolutions when the sanitized evidence is available.

## Local scripts

My backup, restore, and update scripts exist locally. They are deliberately absent from this initial commit. Before adding them, I remove identifying values, review destructive operations and failure handling, and document what has actually been tested.

## Before making the repository public

- Review every tracked file and the complete Git history for secrets and identifying data.
- Check ignored files are not already tracked; .gitignore does not remove committed secrets.
- Review OAuth details, domains, IPs, screenshots, workflow content, and script paths.
- Run an available secret scanner; its clean result is not a guarantee.
- Confirm no database, key, certificate, token, credential export, or backup is committed.
- Rotate any secret that was exposed; deleting a file is not sufficient.
- Validate configuration and distinguish examples from tested procedures.
- Check available GitHub security features for the account and repository; do not assume they are enabled.
- Obtain explicit approval before changing repository visibility.

## Official references

- https://docs.n8n.io/deploy/host-n8n/configure-n8n/security/set-up-ssl
- https://docs.n8n.io/deploy/host-n8n/configure-n8n/basic-configuration/use-environment-variables/database
- https://docs.n8n.io/deploy/host-n8n/configure-n8n/basic-configuration/configuration-examples/configure-webhook-urls-with-reverse-proxy
- https://docs.n8n.io/deploy/host-n8n/keep-n8n-running/backup-and-restore
