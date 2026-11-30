# Google authentication

I use OAuth2 for Gmail and API keys for other supported Google API requests. The credential type must be documented per operation. An API key does not authorize access to private Drive files or private spreadsheets. Service-account usage is not confirmed for this project.

## OAuth2 requirements

- Enable the required API in the intended Google Cloud project.
- Configure the consent screen, audience, scopes, and test users as applicable.
- Register the exact redirect URI shown by the n8n credential.
- Store the client secret in local credentials, not Git.
- Verify authorization, token refresh, and a controlled API operation.

This is a configuration checklist, not evidence that every item was tested for the repository example. The browser must be able to reach the callback; the tunnel route alone does not determine its generated URI.

## API key requirements

Use supported API and application restrictions that match the actual request context. Do not assume browser-referrer restrictions fit server-side calls or that an unverified egress IP can be used safely as a restriction.

My placeholders are `<GCP_PROJECT_ID>`, `<GCP_OAUTH_CLIENT_ID>`, `<GCP_OAUTH_CLIENT_SECRET>`, `<GCP_API_KEY>`, and `<RESOURCE_ID>`. Keys, tokens, authorization codes, document IDs, and account emails must not appear in examples or screenshots.

Reference: https://developers.google.com/identity/protocols/oauth2/web-server
