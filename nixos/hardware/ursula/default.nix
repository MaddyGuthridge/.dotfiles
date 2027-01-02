{
  inputs,
  ...
}:
{
  imports = [
    inputs.nixos-hardware.nixosModules.common-cpu-intel
    inputs.nixos-hardware.nixosModules.common-pc-ssd
    ./hardware-configuration.nix
    ./fstab.nix
    ./network.nix
    ./nvidia.nix
    ../../base.nix
    ../../boot/systemdboot.nix
    ../../boot/kernel/lts.nix

    # Activities
    ../../activities/server/ssh.nix
    ../../activities/server/lidswitch.nix
    ../../activities/server/beszel.nix
    ../../activities/backups.nix
    ../../activities/programming/core.nix
    ../../activities/programming/containers.nix
    ../../activities/programming/python.nix
    ../../activities/programming/zsh.nix
  ];

  networking.hostName = "ursula"; # Define your hostname.

  # Cloudflared
  services.cloudflared = {
    enable = true;
    tunnels = (
      (import ../../activities/server/cloudflared/ursula.nix)
      // (import ../../activities/server/cloudflared/replication.nix)
    );
  };

  # TTY by default
  systemd.defaultUnit = "multi-user.target";

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      # Minifolio
      5020
      5021
      # bnuuy.date
      7891
      # Nextcloud AIO
      8080
      # Jellyfin
      8096
      5030
      # Beszel
      8090
    ];
  };
}
