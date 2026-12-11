_: {
  flake.modules.nixos.communication =
    { ... }:
    {
      programs.kdeconnect.enable = true;
    };

  flake.modules.homeManager.communication =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.vesktop ];
      services.syncthing.enable = true;
    };
}
