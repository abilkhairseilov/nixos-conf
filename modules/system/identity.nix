_: {
  flake.modules.nixos.identity =
    { pkgs, ... }:
    {
      users.users.zhori = {
        isNormalUser = true;
        extraGroups = [
          "wheel"
          "networkmanager"
          "input"
        ];
        shell = pkgs.fish;
      };
    };

  flake.modules.homeManager.identity =
    { ... }:
    {
      home = {
        username = "zhori";
        homeDirectory = "/home/zhori";
        stateVersion = "25.11";
      };
    };
}
