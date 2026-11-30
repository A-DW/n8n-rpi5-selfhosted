# Docker compatibility

I installed `docker.io` through Ubuntu's package route rather than Docker's `docker-ce` repository route. This identifies the package source, not the daemon version currently installed.

`docker-compose` and `docker compose` must be checked on the actual host. I do not infer exact implementation versions from a recalled installation command or promise that the reference YAML works with every legacy implementation.

Omitting a top-level Compose `version` field does not prove compatibility. Validation must use the selected implementation and the fully populated local configuration without publishing expanded secrets.

Package-source changes require preserving data, recording project and volume identity, checking package conflicts, and testing recovery. They are maintenance operations, not documentation-only changes.

Reference: https://docs.docker.com/engine/install/ubuntu/
