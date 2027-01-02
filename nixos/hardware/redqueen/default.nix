{
  inputs,
  ...
}:
{
  imports = [
    inputs.nixos-hardware.nixosModules.raspberry-pi-4
    ./hardware-configuration.nix
    ./fstab.nix
    ../../base.nix
    ../../boot/kernel/latest.nix

    # Activities
    ../../activities/server/ssh.nix
    ../../activities/server/beszel.nix
    ../../activities/backups.nix
    ../../activities/programming/core.nix
    ../../activities/programming/containers.nix
    ../../activities/programming/python.nix
    ../../activities/programming/zsh.nix
  ];

  networking.hostName = "redqueen"; # Define your hostname.

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = true;
    };
  };

  # Cloudflared
  services.cloudflared = {
    enable = true;
    tunnels = (
      (import ../../activities/server/cloudflared/redqueen.nix)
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
    ];
  };
}
