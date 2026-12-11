_: {
  flake.modules.homeManager.terminals =
    { config, pkgs, ... }:

    {
      home.packages = [
        pkgs.foot
        pkgs.kdePackages.konsole
      ];

      programs.kitty = {
        enable = true;

        extraConfig = ''
          # Preserve the exact pre-migration terminal palette as a fallback.
          background            #161B20

          color0                #161B20
          color1                #A974FF
          color2                #63DEDA
          color3                #75FCDD
          color4                #7FB2CB
          color5                #ABA1ED
          color6                #81D5E3
          color7                #CCDBD5
          color8                #C3B5C0
          color9                #D1B2FF
          color10               #F4FFFE
          color11               #FFFFFF
          color12               #C1E2ED
          color13               #DED4FF
          color14               #EEFDFF
          color15               #D3E4FA

          cursor                #CCDBD5

          foreground            #CCDBD5

          selection_background  #D5E4F7
          selection_foreground  #3A4857

          # Override obscure colors for starship prompt (these are greys at the end)
          color255              #9DCBFC
          color254              #134A74
          color253              #BAC8DA
          color252              #3A4857
          color251              #D4BEE6
          color250              #9D89AE
          color249              #FFB4AB
          color248              #93000A

          color232              #003355
          color233              #CFE5FF
          color234              #243240
          color235              #D5E4F7
          color236              #392A49
          color237              #000000
          color238              #690005
          color239              #FFDAD6
          color240              #003355
          # Somehow 232 doesn't work so i gotta use another number

          # Some stuff should specifically use the colors in the middle so they look acceptable in both unthemed light/dark
          color243              #9DCBFC
          color244              #FFB4AB
          color245              #42474E
          include ${config.xdg.configHome}/kitty/themes/noctalia.conf
          font_family                 JetBrainsMono Nerd Font Mono
          font_size                   25
          initial_window_width        80c
          initial_window_height       24c
          scrollback_lines            2000
          wheel_scroll_min_lines      1
          enable_audio_bell           false
          window_padding_width        10
          hide_window_decorations     true
          background_opacity          0.7
          confirm_os_window_close     0
          cursor_trail 1
        '';
      };
    };
}
