{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Needs to be unstable Python, since otherwise building the docs breaks
    # https://github.com/NixOS/nixpkgs/issues/607229
    unstable.python3
  ];
  # Fix uv python ssl.SSLCertVerificationError
  # https://discourse.nixos.org/t/71138
  environment.etc.certfile = {
    source = "/etc/ssl/certs/ca-bundle.crt";
    target = "ssl/cert.pem";
  };
}
