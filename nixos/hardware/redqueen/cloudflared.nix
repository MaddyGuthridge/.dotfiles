{ ... }: {
  # Cloudflared
  services.cloudflared = {
    enable = true;
    tunnels = {
      "96670b8a-f0e8-4124-b93a-5bde6854b35d" = {
        credentialsFile = "/var/lib/cloudflared/96670b8a-f0e8-4124-b93a-5bde6854b35d.json";
        ingress = {
          "redqueen.maddyguthridge.com" = "ssh://localhost:22";
        };
        default = "http_status:404";
      };
    };
  };
}
