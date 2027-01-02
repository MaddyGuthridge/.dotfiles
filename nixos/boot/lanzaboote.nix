{ inputs, pkgs, ... }:
{
  # This requires additional configuration if you want to use it!
  # https://nix-community.github.io/lanzaboote/introduction.html
  imports = [
    inputs.lanzaboote.nixosModules.lanzaboote
  ];

  environment.systemPackages = with pkgs; [
    sbctl
  ];

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
  };
}
