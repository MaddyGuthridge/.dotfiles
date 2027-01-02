{
  inputs,
  ...
}:
{
  imports = [
    inputs.nixos-hardware.nixosModules.raspberry-pi-4
    ./hardware-configuration.nix
    ../../base.nix
    ../../boot/systemdboot.nix

    # Activities
    ../../activities/backups.nix
    ../../activities/programming/core.nix
    ../../activities/programming/containers.nix
    ../../activities/programming/python.nix
    ../../activities/programming/zsh.nix
  ];

  networking.hostName = "ursula"; # Define your hostname.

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
      (import ../../activities/homelab/ursula.nix)
      // (import ../../activities/homelab/replication.nix)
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
    ];
  };
}
