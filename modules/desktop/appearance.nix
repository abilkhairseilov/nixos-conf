_: {
  flake.modules.nixos.appearance =
    { pkgs, ... }:

    {
      programs.dconf.enable = true;
      # The shell and application themes use gsettings at runtime.
      environment.systemPackages = with pkgs; [
        glib
        gsettings-desktop-schemas
      ];
      environment.sessionVariables.XDG_DATA_DIRS = [
        "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
      ];
      fonts = {
        enableDefaultPackages = true;

        fontconfig.defaultFonts = {
          sansSerif = [
            "Inter"
            "Readex Pro"
            "Noto Sans"
          ];

          monospace = [
            "JetBrainsMono Nerd Font"
          ];

          emoji = [ "Twitter Color Emoji" ];
        };

        fontDir.enable = true;
        packages = with pkgs; [
          nerd-fonts.fira-code
          nerd-fonts.jetbrains-mono
          nerd-fonts.symbols-only
          nerd-fonts.adwaita-mono
          nerd-fonts.iosevka
          nerd-fonts.bigblue-terminal

          inter # google sans flex isnt available in Nixpkgs
          material-symbols
          rubik
          twemoji-color-font
          (google-fonts.override {
            fonts = [
              "ReadexPro"
              "SpaceGrotesk"
            ];
          })
          noto-fonts
          hack-font

          font-awesome

          aporetic

          corefonts
          vista-fonts
        ];
      };
    };

  flake.modules.homeManager.appearance =
    {
      pkgs,
      ...
    }:

    {
      home.sessionVariables.GTK_THEME = "adw-gtk3-dark";

      gtk = {
        enable = true;
        theme = {
          name = "adw-gtk3-dark";
          package = pkgs.adw-gtk3;
        };
        cursorTheme = {
          package = pkgs.graphite-cursors;
          name = "graphite-dark-nord";
          size = 24;
        };
        iconTheme = {
          name = "Papirus-Dark";
          package = pkgs.papirus-icon-theme;
        };
        gtk4 = {
          theme = null;
        };
      };

      qt = {
        enable = true;

        platformTheme.name = "kde";

        style = {
          name = "kvantum";
          package = pkgs.kdePackages.qtstyleplugin-kvantum;
        };

        kvantum = {
          enable = true;
          settings.General.theme = "MaterialAdw";
        };
      };

      # Retain the current Qt/Kvantum and Hyprland cursor themes.
      home.packages = with pkgs; [
        bibata-cursors
        kdePackages.breeze
        kdePackages.breeze-icons
      ];
    };
}
