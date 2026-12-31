# Containers

Configs for containers.

Most of these are run on my homelab. Some are intended for quickly spinning up
when testing or developing software.

## Updating and configuring containers

I have a little update script that pulls any running containers (non-running
containers are ignored so that they won't get downloaded).

If starting a container for the first time, you should start it manually with
`docker compose`. From there, the update script should handle it when you run
`update-containers`.

### `homelab.toml`

Configuration for the update script.

* `update_strategy`: how to update. One of:
    * `git`: run `git pull` in the `<container>/repo/` directory.
    * `registry`: run `docker compose pull.

### Images pulled from container registries

These should be pretty simple. All the config is stored in this repo.

### Images built from Git repos

Clone these into the directory `repo`, ie `git clone <URL> repo`.

## `spinup`

A helpful script that can "spin up" containers in this directory.

Usage:

```sh
$ spinup postgres
# Postgres starts
```
