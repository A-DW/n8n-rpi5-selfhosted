# Deployment notes

## My installation history

I installed Docker using Ubuntu packages, rather than adding Docker's upstream package repository. The command I used is `sudo apt install docker.io docker-compose-v2 -y`.

To document exact versions, I check locally:

```bash
docker --version
docker compose version
apt-cache policy docker.io docker-compose-v2
```

`docker compose version` should report Compose v2.

## Version and data safety

I run `n8nio/n8n:2.49.8` and pin the tag instead of using `latest`. Before deploying elsewhere, verify that the registry provides the tag and an ARM64 image, review the release notes, and test compatibility with your workflows. Do not replace a working deployment just to match this example.

The example stores n8n data in a bind mount, `./n8n-data`, which resolves against the directory containing the compose file. Running the file from a different directory can mount an empty directory instead of your data. The directory must be writable by the container user (UID 1000). Identify your live data directory with `docker inspect` before adapting the file.

For an existing instance, preserve the original encryption key. Back up the SQLite database, any associated runtime data, the encryption key, and required configuration through a consistent backup procedure. Do not copy a live SQLite database blindly, and do not delete or overwrite the data directory you need.

## HTTPS and certificate handling

I serve HTTPS directly from n8n using `N8N_SSL_CERT` and `N8N_SSL_KEY`. The container reads certificates from a read-only directory mount. Grant its runtime UID/GID the minimum access needed to traverse the directory and read the certificate and key. Do not make private keys world-readable.

Certificate issuance and renewal remain local operational responsibilities. Verify renewal and whether a container restart is needed to load renewed files.

The example publishes on an explicit Tailscale host address. That address must exist when Docker binds the port. The cloudflared origin must be reachable from the connector's actual network namespace. If the connector runs in another container, localhost and host routing require a different configuration.

The Cloudflare example sets the origin TLS server name to the certificate hostname and keeps certificate verification enabled instead of using `noTLSVerify`. Validate the real forwarded-header chain before choosing `N8N_PROXY_HOPS`.

## Google APIs and callbacks

I use Gmail OAuth2 and API keys for other Google API requests. The required credential type depends on the operation and resource. An API key does not grant access to private Drive files or Sheets; document each integration against the authentication mechanism it actually uses.

Keep API keys, client secrets, access tokens, and refresh tokens outside this repository, and restrict keys to the APIs and application context that support your use case.

OAuth redirect URIs must match the callback shown by n8n and the URI registered with Google. The tunnel route alone does not rewrite the URI that n8n generates, so compare the credential's callback URL with what you registered.

The sample tunnel permits the OAuth2 callback and production webhook paths only. It intentionally excludes the editor, test webhook paths, and other endpoints. Review any additional trigger routes individually.

## Troubleshooting

Topics I worked through include HTTPS and secure-cookie behavior, certificate paths, private-key readability in Docker, and certificate directory mounts. See [troubleshooting](08-troubleshooting.md).

## Local scripts

Sanitized versions of my backup, update, and certificate-renewal scripts are in [`scripts/`](../scripts/README.md). I have not published a restore script; see [backups and updates](07-backups-and-updates.md) for the restore procedure.

## Before making the repository public

- Review every tracked file and the complete Git history for secrets and identifying data.
- Check that ignored files are not already tracked; .gitignore does not remove committed secrets.
- Review OAuth details, domains, IPs, screenshots, workflow content, and script paths.
- Run an available secret scanner; a clean result is not a guarantee.
- Confirm no database, key, certificate, token, credential export, or backup is committed.
- Rotate any secret that was exposed; deleting a file is not sufficient.
- Check which GitHub security features are enabled for the account and repository.

## Official references

- https://docs.n8n.io/deploy/host-n8n/configure-n8n/security/set-up-ssl
- https://docs.n8n.io/deploy/host-n8n/configure-n8n/basic-configuration/use-environment-variables/database
- https://docs.n8n.io/deploy/host-n8n/configure-n8n/basic-configuration/configuration-examples/configure-webhook-urls-with-reverse-proxy
- https://docs.n8n.io/deploy/host-n8n/keep-n8n-running/backup-and-restore
