{ pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;
  };
  # This is technically unsafe, since being in the docker group technically
  # makes you root. Scary! I need to find a way to have Docker enabled but have
  # its systemd service stopped and require root to start it or something.
  users.users.maddy.extraGroups = [ "docker" ];

  environment.systemPackages = [
    (pkgs.writeShellScriptBin "gocker" "exec -a $0 ${pkgs.docker}/bin/docker $@")
  ];
}
