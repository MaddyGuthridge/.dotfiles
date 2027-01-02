{
  # Ursula
  "08c5c9c4-e6c0-4e4b-9735-e164cef8be40" = {
    credentialsFile = "/var/lib/cloudflared/08c5c9c4-e6c0-4e4b-9735-e164cef8be40.json";
    ingress = {
      # Remote access
      "ursula.maddyguthridge.com" = "ssh://localhost:22";
      # Portfolio website
      "maddyguthridge.com" = "http://localhost:5020";
      # Nextcloud
      "nextcloud.maddyguthridge.com" = "http://localhost:11000";
      # bnuuy.date
      "bnuuy.date" = "http://localhost:7891";
      # Monitoring
      "beszel.maddyguthridge.com" = "http://localhost:8090";
      # Documentation sites
      "minifolio.maddyguthridge.com" = "http://localhost:5021";
    };
    default = "http_status:404";
  };
}
