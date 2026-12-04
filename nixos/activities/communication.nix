{ pkgs, inputs, ... }:
{
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    thunderbird-esr
    unstable.teams-for-linux
    # Discord currently broken due to auto-updater being borked
    # https://github.com/NixOS/nixpkgs/issues/587050#issuecomment-7146394872
    # unstable.discord
    (pkgs.callPackage pkgs.unstable.discord.override {
      unwrappedDiscord = pkgs.unstable.discord.unwrappedDiscord.overrideAttrs (old: {
        nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
        postInstall = (old.postInstall or "") + ''
          for app in $out/opt/*/; do
            jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
              "$app/resources/build_info.json" > build_info.json
            install -m444 build_info.json "$app/resources/build_info.json"
          done
        '';
      });
    })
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
