# Oct 5, 2206
# Problems building on optimized systems. The easiest fix is to just turn off some compiler tricks
#
# Nov 29, 2026
# Zopfli continues to be problematic. Since the whole point of it is slow but good compression, I
# think it's fair to give up on optimization efforts and just fall back to the unoptimized pacakge.
{ inputs, ... }: {
  flake.overlays.zopfli-py =
    _final: prev:
    let
      plain-pkgs = import inputs.nixpkgs { inherit (prev.stdenv.hostPlatform) system; };
    in
    {
      zopfli = plain-pkgs.zopfli;

      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (_python-final: python-prev: {
          zopfli = python-prev.zopfli.overrideAttrs {
            buildInputs = [
              plain-pkgs.zopfli
            ];
          };
        })
      ];
    };
}
