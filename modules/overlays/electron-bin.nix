# I hate building Electron
{ ... }: {
  flake.overlays.electron-bin =
    _final: prev:
    let
      bin-packages = builtins.filter (name: builtins.match "electron_[0-9]+-bin" name != null) (
        builtins.attrNames prev
      );
      package-list = map (bin-name: {
        name = prev.lib.head (prev.lib.splitString "-bin" bin-name);
        value = prev.${bin-name};
      }) bin-packages;
    in
    {
      electron = prev.electron-bin;
    }
    // builtins.listToAttrs package-list;
}
