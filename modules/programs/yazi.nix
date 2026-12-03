{ ... }: {
  flake.homeModules.yazi = { pkgs, ... }: {
    programs.yazi = {
      enable = true;
      enableZshIntegration = true;
      enableBashIntegration = true;
      enableNushellIntegration = true;

      extraPackages = with pkgs; [
        glow
        ouch
      ];
    };
  };
}
