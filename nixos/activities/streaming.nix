{ config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Audio and video routing
    crosspipe
    # DSLR as webcam
    gphoto2
    ffmpeg
    v4l-utils
    # Video editing
    kdePackages.kdenlive
    shotcut
  ];

  boot.extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback.out ];
  boot.kernelModules = [
    # Allow creating arbitrary webcams
    "v4l2loopback"
  ];
  boot.extraModprobeConfig = ''
    options v4l2loopback exclusive_caps=1 card_label="Virtual Camera"
  '';

  programs.obs-studio = {
    enable = true;

    # optional Nvidia hardware acceleration
    # Annoyingly, this causes it to compile from source, since it is not cached,
    # even in the nixos-cuda cache. Hopefully that will be fixed in 27.05.
    package = (
      pkgs.obs-studio.override {
        cudaSupport = true;
      }
    );

    plugins = with pkgs.obs-studio-plugins; [
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-gstreamer
      obs-vkcapture
    ];
  };
}
