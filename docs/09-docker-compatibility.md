# Docker compatibility

I installed `docker.io` from Ubuntu's packages rather than `docker-ce` from Docker's repository, and I tested this setup on that installation.

The package name does not tell you the daemon version. Check it with `docker --version` and `apt-cache policy docker.io`.

`docker compose` and `docker-compose` are different programs. Check which one your host has and its version before you run the commands in these docs. The Compose file omits the top-level `version` field, which current Compose ignores.

If you change Docker package sources, back up first and keep your volumes. Check the project and volume names afterwards.

Reference: https://docs.docker.com/engine/install/ubuntu/
