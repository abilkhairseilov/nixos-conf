_: {
  flake.modules.homeManager.files =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        kdePackages.dolphin
        kdePackages.ark
        nomacs
      ];
      xdg.mimeApps = {
        enable = true;
        defaultApplications = {
          "image/png" = [ "org.nomacs.ImageLounge.desktop" ];
          "image/jpeg" = [ "org.nomacs.ImageLounge.desktop" ];
          "image/gif" = [ "org.nomacs.ImageLounge.desktop" ];
          "image/webp" = [ "org.nomacs.ImageLounge.desktop" ];
          "image/bmp" = [ "org.nomacs.ImageLounge.desktop" ];
          "inode/directory" = [ "org.kde.dolphin.desktop" ];
        };
        associations.added = {
          "image/png" = [ "org.nomacs.ImageLounge.desktop" ];
          "image/jpeg" = [ "org.nomacs.ImageLounge.desktop" ];
          "image/gif" = [ "org.nomacs.ImageLounge.desktop" ];
          "image/webp" = [ "org.nomacs.ImageLounge.desktop" ];
          "image/bmp" = [ "org.nomacs.ImageLounge.desktop" ];
          "inode/directory" = [ "org.kde.dolphin.desktop" ];
        };
      };
    };
}
