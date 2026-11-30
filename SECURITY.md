# Security policy

I maintain this repository as a sanitized reference, not a managed service or security guarantee. Dependencies retain their own licenses and security reporting processes.

## Sensitive reports

If private vulnerability reporting is available and enabled, use that route for sensitive repository concerns. Its availability has not been verified here. Do not publish working credentials or private infrastructure details in public issues. Upstream vulnerabilities belong with the affected vendor.

## Secrets

Local configuration, private keys, tunnel credentials, databases, and backups must remain outside Git. Ignore rules do not remove tracked files or old commits. If a real secret is exposed, revoke or rotate it before repository cleanup; deleting a file does not revoke access.

## Publication requirements

Before publication, review tracked files and history, inspect screenshots and exports, run an available secret scanner, and check which GitHub security features are actually enabled. A clean scan is not proof that no sensitive information exists.

Deployment validation must separately cover image support, HTTPS trust, certificate renewal, application authentication, tailnet policy, webhook verification, and recovery. Syntax checks alone do not establish operational security.
