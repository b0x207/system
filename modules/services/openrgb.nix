{ ... }: {
  flake.nixosModules.openrgb = { pkgs, ... }: {
    services.hardware.openrgb = {
      enable = true;
    };

    systemd.services.openrgb-direct = {
      description = "Turn off rgb";
      wantedBy = [ "multi-user.target" ];
      after = [ "openrgb.service" ];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStart = "${pkgs.lib.getExe pkgs.openrgb} --mode direct --brightness 0";
      };
    };
  };
}
