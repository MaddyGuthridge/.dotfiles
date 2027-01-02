{ pkgs, ... }:
{
  # Occasionally, NVIDIA drivers get borked with new kernel versions. If that
  # happens, I may need to swap out for the latest working LTS
  boot.kernelPackages = pkgs.linuxPackages;
}
