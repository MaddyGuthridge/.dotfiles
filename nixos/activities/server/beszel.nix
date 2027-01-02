{ ... }:
{
  services.beszel.agent = {
    enable = true;
    smartmon.enable = true;
    # The env file needs to contain the following secrets:
    # KEY (the hub's public key)
    # TOKEN (the token generated for this instance)
    environmentFile = "/var/lib/beszel-agent/agent.env";
    environment = {
      HUB_URL = "https://beszel.maddyguthridge.com";
    };
  };
}
