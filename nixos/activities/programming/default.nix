{ config, pkgs, ... }:
let
  zeditor = pkgs.unstable.zed-editor;
in
{
  imports = [
    ./core.nix
    ./c.nix
    ./containers.nix
    ./nix.nix
    ./python.nix
    ./rust.nix
    ./rpi.nix
    ./zsh.nix
    ./vm.nix
  ];
  environment.systemPackages = with pkgs; [
    # Software management
    unstable.mise
    devenv
    # Git tools
    git-repo
    # Terminal emulators
    unstable.ratty
    # Text editors
    unstable.vscode
    unstable.vscodium
    # zed is zeditor
    zeditor
    (pkgs.writeShellScriptBin "zed" "exec -a $0 ${zeditor}/bin/zeditor $@")
    # API clients
    insomnia
    unstable.bruno
    # Programming languages
    unstable.typst
    nasm
    # Additional tools
    jdt-language-server
    android-tools
    eyedropper
    share-preview
    gh # GitHub CLI
    just
    just-lsp
    # Additional web browsers for testing
    ungoogled-chromium
    # Ladybird currently does not build on 26.05
    # ladybird
    # Webdrivers
    geckodriver
    chromedriver
    # Libraries missing for playwright :(
    # https://wiki.nixos.org/wiki/Playwright
    unstable.playwright-driver.browsers
  ];

  environment.variables = {
    PLAYWRIGHT_BROWSERS_PATH="${pkgs.unstable.playwright-driver.browsers}";
    PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS="true";
  };
}
