{ config, pkgs, ... }:
{
  # dictionary
  environment.etc."dict.conf".text = "server dict.org";
  # Word list
  environment.wordlist.enable = true;

  environment.systemPackages = with pkgs; [
    obsidian
    libreoffice-qt-stable
    pinta
    gimp
    inkscape
    krita
    file-roller
    pandoc
    censor
    ghostscript
    dict
  ];

  # Fonts
  fonts = {
    enableDefaultPackages = true;
    fontDir.enable = true;
    packages = with pkgs; [
      comic-neue
      comic-mono
      hack-font
      liberation_ttf
      raleway
      roboto
      helvetica-neue-lt-std
    ];
  };

}
