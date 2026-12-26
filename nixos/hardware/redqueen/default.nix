{
  inputs,
  ...
}:
{
  imports = [
    inputs.nixos-hardware.nixosModules.raspberry-pi-4
    ./hardware-configuration.nix
    ../../base.nix
    # Desktop environments
    ../../environments/gnome.nix
    # Activities
    ../../activities/programming/core.nix
    ../../activities/programming/python.nix
  ];

  networking.hostName = "redqueen"; # Define your hostname.

  # GDM login screen
  services.displayManager.gdm.enable = true;
  services.displayManager.defaultSession = "gnome";
}
