{ ... }: {
  flake.nixosModules.wakeonlan = { config, ... }: {
    networking.interfaces.enp5s0.wakeOnLan =
      # This configuration is specialized
      assert config.networking.hostName == "desktop";
      {
        enable = true;
        policy = [ "magic" ];
      };
  };
}
