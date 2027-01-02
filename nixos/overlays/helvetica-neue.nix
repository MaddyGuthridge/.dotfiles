# Turn Helvetica Neue into Liberation Sans.
# Since Helvetica Neue is proprietary, it needs to be fetched from random
# other websites, which really enjoy blocking NixOS. To save the trouble, it
# is best to just force an open-source option instead.
# https://github.com/NixOS/nixpkgs/issues/359366
final: prev: {
  helvetica-neue-lt-std = prev.liberation_ttf;
}
