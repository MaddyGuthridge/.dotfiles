{ pkgs, inputs, ... }:
{
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    thunderbird-esr
    unstable.teams-for-linux
    unstable.discord
    slack
    zoom-us
    signal-desktop
    nextcloud-client
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    # Arrpc implements Discord's RPC server
    arrpc
    # VPN
    proton-vpn
  ];
  systemd.packages = with pkgs; [
    arrpc
  ];

  # KDE Connect (open firewall explicitly)
  programs.kdeconnect = {
    enable = true;
  };
}
