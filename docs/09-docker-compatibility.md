# Docker compatibility

I installed `docker.io` from Ubuntu's packages rather than `docker-ce` from Docker's repository, and I tested this setup on that installation.

The package name does not tell you the daemon version. Check it with `docker --version` and `apt-cache policy docker.io`.

These docs use `docker compose` (Compose v2), installed from Ubuntu's `docker-compose-v2` package. The legacy `docker-compose` v1 binary (Ubuntu's `docker-compose` package) is a different program and is not used here. Check it with `docker compose version`. The Compose file omits the top-level `version` field, which current Compose ignores.

If you change Docker package sources, back up first and keep your volumes. Check the project and volume names afterwards.

Reference: https://docs.docker.com/engine/install/ubuntu/
