{ ... }: {
  flake.homeModules.dino-xmpp = { pkgs, ... }: {
    home.packages = with pkgs; [ dino ];
  };
}
