# Dec 25, 2026
# Upstream's pyproject.toml names the project "vimiv", which doesn't match the pname so we must
# skip checking metadata
{ ... }: {
  flake.overlays.vimiv-qt = _: prev: {
    vimiv-qt = prev.vimiv-qt.overridePythonAttrs {
      dontCheckPythonMetadata = true;
    };
  };
}
