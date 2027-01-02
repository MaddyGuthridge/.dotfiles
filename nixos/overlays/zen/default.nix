# Trans pride version of Zen Browser
{ inputs }:
final: prev:
let
  zen = inputs.zen-browser.packages.${prev.stdenv.hostPlatform.system}.default;
in
{
  zen-browser = prev.symlinkJoin {
    name = "${zen}-pride";
    paths = [ zen ];
    postBuild = ''
      set -euo pipefail

      rm -rf $out/share/icons
      install -D ${./zen1024.png} $out/share/icons/hicolor/1024x1024/apps/zen-browser.png
      install -D ${./zen512.png} $out/share/icons/hicolor/512x512/apps/zen-browser.png
    '';
  };
}
