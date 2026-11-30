# .dotfiles

Become Maddy by stealing her dotfiles.

## Installation

### NixOS

For a first installation:

```sh
# Replace 'yzma' with the desired system name
sudo nixos-rebuild boot --flake ~/.dotfiles/nixos#yzma
```

You can then reboot into the newly-built system.

### Configurations

These are configured using GNU stow.

```sh
# Global configurations
stow --no-folding -t ~ globals
# System-specific configurations
stow --no-folding -d systems -t ~ $(hostname)
```

## Updating and rebuilding NixOS

I generally use `nh`. After a first install, you can use the following commands:

```sh
# Build and stage changes for next reboot
nh os boot -t
# Update and stage changes for next reboot
nh os boot -tu
# Build and switch to new system (may crash for large changes)
nh os switch -t
```

Update Mise packages:

```sh
MISE_GITHUB_TOKEN=$(gh auth token) mise upgrade
```

## Other nice-to-knows

```sh
# Repair the nix store if it gets corrupted
sudo nix-store --verify --check-contents --repair
# Rollback to previous generation
nh os rollback
```

## What's what

* [`globals`](./globals): Global dotfiles.

* [`systems`](./systems): System-specific dotfiles.

* [`nixos`](./nixos): My NixOS config.

* [`shell`](./shell): Shell configurations loaded on shell startup.

* [`docs`](./docs): Documentation and setup instructions for various things.

* [`dockers`](./dockers): Docker compose definitions, mostly for quickly 
  spinning up images for testing.

* [`other`](./other): Other stuff, mostly old configs which I don't use
  currently.

* [`README.md`](./README.md): this file.
