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
        defaultApplications =
          let
            browser = "helium";
          in
          {
            "text/html" = "${browser}.desktop";
            "x-scheme-handler/http" = "${browser}.desktop";
            "x-scheme-handler/https" = "${browser}.desktop";
            "x-scheme-handler/about" = "${browser}.desktop";
            "x-scheme-handler/unknown" = "${browser}.desktop";
          };
      };
    };
}
