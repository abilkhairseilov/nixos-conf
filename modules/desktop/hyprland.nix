_: {
  flake.modules.nixos.hyprland =
    { ... }:
    {
      programs.hyprland = {
        enable = true;
        withUWSM = true;
        xwayland.enable = true;
      };
      services = {
        # Ly launches the Wayland session; XWayland remains available for X11 apps.
        displayManager.ly = {
          enable = true;
          x11Support = false;
        };
        xserver.xkb.options = "ctrl:nocaps";
        geoclue2.enable = true;
      };
      xdg.portal = {
        enable = true;
        # The Hyprland NixOS module already installs both GTK and Hyprland portals.
        config = {
          common.default = [ "gtk" ];
          hyprland.default = [
            "hyprland"
            "gtk"
          ];
        };
      };
    };

  flake.modules.homeManager.hyprland =
    { pkgs, ... }:
    {
      # Utilities referenced by the current Lua keybinds, plus manual fallbacks.
      home.packages = with pkgs; [
        libnotify
        wl-clipboard
        grim
        slurp
        tesseract
        hyprpicker
        xdg-user-dirs
        nwg-displays
        fuzzel
        kanshi
        hyprshot
        satty
        swappy
      ];
    };
}
