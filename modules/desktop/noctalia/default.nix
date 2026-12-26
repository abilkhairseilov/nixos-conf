_: {
  flake.modules.nixos.noctalia =
    { ... }:
    {
      # Launched by the existing Hyprland start hook, not by a second user service.
      programs.noctalia.enable = true;
    };

  flake.modules.homeManager.noctalia =
    { pkgs, ... }:

    {
      home.packages = [
        pkgs.wf-recorder # Also available to the recorder plugin.
        pkgs.imagemagick
      ];

      xdg.configFile."noctalia/config.toml".text = builtins.readFile ./config.toml;
    };
}
