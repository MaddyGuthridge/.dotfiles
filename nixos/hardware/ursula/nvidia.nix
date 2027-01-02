{ ... }:
{
  # Configure Nvidia drivers
  hardware.graphics.enable = true;
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    nvidiaPersistenced = true;
  };
  # Allow access in containers
  hardware.nvidia-container-toolkit.enable = true;
}
