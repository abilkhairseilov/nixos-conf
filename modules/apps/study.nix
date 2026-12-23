_: {
  flake.modules.homeManager.study =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        obsidian
        sioyek
        kdePackages.okular
        anki-bin
      ];
      xdg.mimeApps = {
        enable = true;
        # defaultApplications."application/pdf" = [ "org.kde.okular.desktop" ];
        defaultApplications."application/pdf" = [ "sioyek.desktop" ];
        associations.added."application/pdf" = [ "sioyek.desktop" ];
      };
    };
}
