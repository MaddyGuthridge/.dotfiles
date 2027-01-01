# Base configuration.
# Provides critical default settings.

{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
{
  nixpkgs.config = {
    allowUnfree = true;
    packageOverrides = pkgs: {
      unstable = import inputs.nixpkgs-unstable {
        system = pkgs.stdenv.hostPlatform.system;
        config = config.nixpkgs.config;
      };
      # You can add 25.11 the exact same way:
      legacy2511 = import inputs.nixpkgs-2511 {
        system = pkgs.stdenv.hostPlatform.system;
        config = config.nixpkgs.config;
      };
    };
    permittedInsecurePackages = [
      # Occasionally I need to pin old packages or they break
    ];
  };

  # Add the CUDA cache so I can use OBS
  nix.settings = {
    extra-substituters = [
      "https://cache.nixos-cuda.org"
    ];
    extra-trusted-public-keys = [
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };

  # Turn Helvetica Neue into Liberation Sans.
  # Since Helvetica Neue is proprietary, it needs to be fetched from random
  # other websites, which really enjoy blocking NixOS. To save the trouble, it
  # is best to just force an open-source option instead.
  # https://github.com/NixOS/nixpkgs/issues/359366
  nixpkgs.overlays = [
    (final: prev: {
      helvetica-neue-lt-std = prev.liberation_ttf;
    })
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Plymouth boot animation
  boot.plymouth = {
    enable = true;
  };

  # Occasionally, NVIDIA drivers get borked with new kernel versions. If that
  # happens, I may need to swap out for the latest working LTS, which can be
  # determined using https://endoflife.date/linux
  boot.kernelPackages = pkgs.linuxPackages_latest;
  # boot.kernelPackages = pkgs.linuxPackages_7_3;

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Australia/Sydney";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_AU.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_AU.UTF-8";
    LC_IDENTIFICATION = "en_AU.UTF-8";
    LC_MEASUREMENT = "en_AU.UTF-8";
    LC_MONETARY = "en_AU.UTF-8";
    LC_NAME = "en_AU.UTF-8";
    LC_NUMERIC = "en_AU.UTF-8";
    LC_PAPER = "en_AU.UTF-8";
    LC_TELEPHONE = "en_AU.UTF-8";
    LC_TIME = "en_AU.UTF-8";
  };

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.maddy = {
    isNormalUser = true;
    description = "Maddy Guthridge";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  # Allow running arbitrary executables
  # https://nix.dev/guides/faq#how-to-run-non-nix-executables
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      alsa-lib
      fontconfig
      freetype
      glibc.static
      # libsigcxx
      libx11
      libxext
      libxft
      libxi
      libxrender
      libxtst
      zlib
    ];
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # Stow is required to configure dotfiles
    stow
    #  vim # Do not forget to add an editor to edit configuration.nix!
    # The Nano editor is also installed by default.
    wget
    zsh
    git
    unstable.cloudflared
    zip
    jq
    tree
    ripgrep
    fastfetch
    hyfetch
    trash-cli
    # Debugging tools
    dig
    file
    iperf
    resources
    usbutils
    lsof
    # Just editor to build the system
    just
    just-lsp
  ];

  # Make AppImages runnable
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # Ibus input methods
  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [
      # Your engines here
    ];
  };

  # Nix rebuilds like to use 100% CPU if something compiles from source.
  # This at least stops the system from locking up.
  systemd.services.nix-daemon.serviceConfig = {
    # Nice Nix daemon
    Nice = lib.mkForce 15;
    CPUWeight = 5;
    IOSchedulingClass = lib.mkForce "idle";
    IOSchedulingPriority = lib.mkForce 7;
  };

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 7d --keep 10";
    flake = "/home/maddy/.dotfiles/nixos";
  };

  # GnuPG Agent
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # plocate
  services.locate = {
    enable = true;
    interval = "daily";
  };

  # Enable debuginfod to get stack traces on crash
  environment.enableDebugInfo = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
