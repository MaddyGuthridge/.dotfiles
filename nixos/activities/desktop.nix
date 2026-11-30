# Packages used when I want a full desktop system
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    wineWow64Packages.stableFull
    gnome-power-manager
  ];
}
