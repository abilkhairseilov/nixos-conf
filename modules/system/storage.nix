_: {
  flake.modules.nixos.storage =
    { pkgs, ... }:
    {
      services = {
        snapper.configs.home = {
          SUBVOLUME = "/home";
          TIMELINE_CREATE = true;
          TIMELINE_CLEANUP = true;
					TIMELINE_LIMIT_DAILY = 1;
					TIMELINE_LIMIT_WEEKLY = 2;
					TIMELINE_LIMIT_MONTHLY = 4;
        };
        gvfs.enable = true;
        udisks2.enable = true;
      };
      environment.systemPackages = [ pkgs.ntfs3g ];
    };
}
