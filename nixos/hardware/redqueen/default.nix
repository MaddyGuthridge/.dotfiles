{
  inputs,
  ...
}:
{
  imports = [
    inputs.nixos-hardware.nixosModules.raspberry-pi-4
    ./hardware-configuration.nix
    ../../base.nix

    # Activities
    ../../activities/programming/core.nix
    ../../activities/programming/containers.nix
    ../../activities/programming/python.nix
    ../../activities/programming/zsh.nix

    # Cloudflare tunnel
    ./cloudflared.nix
  ];

  networking.hostName = "redqueen"; # Define your hostname.

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = true;
    };
  };

  # TTY by default
  systemd.defaultUnit = "multi-user.target";
}
