# Dec 24, 2026
# Nixpkgs bumped LLVM to default at version 23. Nixd breaks due to a function signature changing
# between LLVM versions. The easy solution: pin LLVM 21.
{ ... }: {
  flake.overlays.nixd = final: prev: {
    nixd = prev.nixd.override {
      llvmPackages = final.llvmPackages_21;
    };
  };
}
