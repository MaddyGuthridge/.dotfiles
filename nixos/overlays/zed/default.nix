# Pride version of Zed editor
final: prev: {
  zed-editor = prev.symlinkJoin {
    name = "${prev.zed-editor.name}-pride";
    paths = [ prev.zed-editor ];
    postBuild = ''
      set -euo pipefail

      rm -rf $out/share/icons
      install -D ${./zeditor1024.png} $out/share/icons/hicolor/1024x1024/apps/zed.png
      install -D ${./zeditor512.png} $out/share/icons/hicolor/512x512/apps/zed.png
    '';
  };
}
