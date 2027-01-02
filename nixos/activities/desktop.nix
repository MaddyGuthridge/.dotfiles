# Packages used when I want a full desktop system
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    wineWow64Packages.stableFull
    gnome-power-manager
    resources
  ];

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "au";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Plymouth boot animation
  boot.plymouth = {
    enable = true;
  };
}
