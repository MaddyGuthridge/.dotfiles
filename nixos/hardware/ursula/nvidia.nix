{ config, ... }:
{
  # Configure Nvidia drivers
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    # Pin to supported driver version. The GPU is ancient.
    branch = "legacy_580";
    modesetting.enable = true;
    open = false;
    nvidiaPersistenced = true;
  };
  # Allow access in containers
  hardware.nvidia-container-toolkit.enable = true;
}
