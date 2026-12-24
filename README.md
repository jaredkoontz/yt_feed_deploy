# YT Feed Deploy

Docker compose deployment for https://github.com/jaredkoontz/yt_feed.

Contains the edge server and nginx config, as well as a helper script for deploying on new servers

## Usage

To use:

```shell
curl -fsSLO https://github.com/jaredkoontz/yt_feed_deploy/releases/latest/download/install.sh
chmod +x install.sh
./install.sh
```

This installs the latest release. Pass a tag to use the compose file from a specific one, e.g. `./install.sh v1.0.3`.

## Versions and updates

`docker-compose.yml` uses `major.minor` image tags (e.g. `1.0`), which always point at the newest patch release.
To pick up new patches, run this from the `yt-feed` directory:

```shell
docker compose up -d
```

To do that automatically, add it to cron (adjust the path):

```
0 4 * * * cd /path/to/yt-feed && docker compose up -d
```

## Releasing

Every merge to `main` publishes the next patch version: the edge image is tagged `1.0.x`, `1.0`, `latest` and `main`,
and a GitHub release is created with the install files. Don't push version tags by hand.

To start a new minor or major series, change the `yt_feed_deploy` image tag in `docker-compose.yml` (e.g. to `1.1`).
That merge is released as `1.1.0`. The `yt_feed` app is versioned separately, in its own repo.
