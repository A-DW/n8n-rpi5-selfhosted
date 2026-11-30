# Google authentication

I use OAuth2 for Gmail and API keys for other Google API requests, and I tested both in n8n. An API key cannot access private Drive files or private spreadsheets; those operations need user authorization.

## Gmail OAuth2

- Enable the Gmail API in your Google Cloud project.
- Configure the consent screen, scopes and test users.
- Create the OAuth client and register the exact redirect URI shown by the n8n credential.
- Enter the client ID and secret in the n8n credential, never in Git.
- Authorize, then run a test operation to confirm token refresh works.

The browser must be able to reach the callback. The Cloudflare example in this repository allows that path.

## API keys

Enable only the APIs you use, and restrict each key to those APIs. Pick application restrictions that match how n8n calls Google. Browser-referrer restrictions do not suit server-side requests.

## Placeholders

| Real value | Placeholder |
| --- | --- |
| Google Cloud project | `<GCP_PROJECT_ID>` |
| OAuth client ID | `<GCP_OAUTH_CLIENT_ID>` |
| OAuth client secret | `<GCP_OAUTH_CLIENT_SECRET>` |
| API key | `<GCP_API_KEY>` |
| Document or spreadsheet ID | `<RESOURCE_ID>` |

Keep keys, tokens, authorization codes and account emails out of examples and screenshots.

Reference: https://developers.google.com/identity/protocols/oauth2/web-server
