{ inputs, ... }: {
  flake.modules.homeManager.browser =
    { pkgs, ... }:
    {
      # imports = [ inputs.helium.homeManagerModules.default ];
      programs.librewolf.enable = true;
      home.packages = [
        # pkgs.firefox
        pkgs.mpv-handler
        inputs.helium.packages.${pkgs.system}.default
      ];
      xdg.mimeApps = {
        enable = true;
        defaultApplications = {
          "text/html" = "librewolf.desktop";
          "x-scheme-handler/http" = "librewolf.desktop";
          "x-scheme-handler/https" = "librewolf.desktop";
          "x-scheme-handler/about" = "librewolf.desktop";
          "x-scheme-handler/unknown" = "librewolf.desktop";
        };
      };
    };
}
