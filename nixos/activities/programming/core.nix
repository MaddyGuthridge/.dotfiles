{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    bat
    ghostty
    unstable.nushell
  ];
}
