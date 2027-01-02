{ ... }:
{
  networking.networkmanager = {
    enable = true;
    # Don't let the wifi go to sleep, as that means things break if the ethernet
    # ever acts up.
    wifi.powersave = false;
  };
}
